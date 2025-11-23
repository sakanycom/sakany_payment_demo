const { onRequest } = require('firebase-functions/v2/https');
const { onCall, HttpsError } = require('firebase-functions/v2/https');
const admin = require('firebase-admin');
const axios = require('axios');
const cors = require('cors')({ origin: true });

admin.initializeApp();

const PAYMOB_API_KEY = 'ZXlKaGJHY2lPaUpJVXpVeE1pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SmpiR0F6Y3lJNklrMWxjbU5vWVc1MElpd2ljSEp2Wm1sc1pWOXdheUk2TVRBM01EWXdNeXdpYm1GdFpTSTZJakUzTmpNNE5EWXhOall1TkRVME1qSXlJbjAuaVpOdlRORUQ1SnAwM2xGOEcyS1BXSmNaU3Q2d1NTc2xONVpYVE1oU1BrYTFFd0ZZeE5rTVpjaTNyZENsaTdBMjJpbUNFX2kzdnNSMTlwb290N1ZlZFE=';
const PAYMOB_INTEGRATION_ID_CARD = '5244754';
const PAYMOB_INTEGRATION_ID_WALLET = '5244769';
const PAYMOB_IFRAME_ID_CARD = '952098';
const PAYMOB_API_URL = 'https://accept.paymob.com/api';

async function getAuthToken() {
    const response = await axios.post(`${PAYMOB_API_URL}/auth/tokens`, {
        api_key: PAYMOB_API_KEY,
    });
    return response.data.token;
}

async function createOrder(authToken, amount, currency = 'EGP') {
    const response = await axios.post(`${PAYMOB_API_URL}/ecommerce/orders`, {
        auth_token: authToken,
        delivery_needed: 'false',
        amount_cents: Math.round(amount * 100),
        currency: currency,
        items: [],
    });
    return response.data.id;
}

async function getPaymentKey(authToken, orderId, amount, billingData, integrationId, currency = 'EGP') {
    const response = await axios.post(`${PAYMOB_API_URL}/acceptance/payment_keys`, {
        auth_token: authToken,
        amount_cents: Math.round(amount * 100),
        expiration: 3600,
        order_id: orderId,
        billing_data: billingData,
        currency: currency,
        integration_id: parseInt(integrationId),
    });
    return response.data.token;
}

exports.initiateCardPayment = onCall(async (request) => {
    if (!request.auth) {
        throw new HttpsError('unauthenticated', 'User must be authenticated');
    }

    const { amount, currency = 'EGP', billingData, bookingId } = request.data;

    if (!amount || !billingData || !bookingId) {
        throw new HttpsError('invalid-argument', 'Missing required parameters');
    }

    try {
        const authToken = await getAuthToken();
        const orderId = await createOrder(authToken, amount, currency);
        const paymentKey = await getPaymentKey(authToken, orderId, amount, billingData, PAYMOB_INTEGRATION_ID_CARD, currency);

        const transactionRef = await admin.firestore().collection('transactions').add({
            bookingId: bookingId,
            studentId: request.auth.uid,
            amount: amount,
            currency: currency,
            status: 'pending',
            paymentMethod: 'card',
            paymobOrderId: orderId.toString(),
            createdAt: admin.firestore.FieldValue.serverTimestamp(),
        });

        return {
            success: true,
            iframeUrl: `https://accept.paymob.com/api/acceptance/iframes/${PAYMOB_IFRAME_ID_CARD}?payment_token=${paymentKey}`,
            transactionId: transactionRef.id,
            orderId: orderId,
        };
    } catch (error) {
        throw new HttpsError('internal', error.message);
    }
});

exports.initiateWalletPayment = onCall(async (request) => {
    if (!request.auth) {
        throw new HttpsError('unauthenticated', 'User must be authenticated');
    }

    const { amount, currency = 'EGP', billingData, mobileNumber, bookingId } = request.data;

    if (!amount || !billingData || !mobileNumber || !bookingId) {
        throw new HttpsError('invalid-argument', 'Missing required parameters');
    }

    try {
        const authToken = await getAuthToken();
        const orderId = await createOrder(authToken, amount, currency);
        const paymentKey = await getPaymentKey(authToken, orderId, amount, billingData, PAYMOB_INTEGRATION_ID_WALLET, currency);

        const payResponse = await axios.post(`${PAYMOB_API_URL}/acceptance/payments/pay`, {
            source: {
                identifier: mobileNumber,
                subtype: 'WALLET',
            },
            payment_token: paymentKey,
        });

        const transactionRef = await admin.firestore().collection('transactions').add({
            bookingId: bookingId,
            studentId: request.auth.uid,
            amount: amount,
            currency: currency,
            status: 'pending',
            paymentMethod: 'wallet',
            paymobOrderId: orderId.toString(),
            createdAt: admin.firestore.FieldValue.serverTimestamp(),
        });

        return {
            success: payResponse.data.success || false,
            redirectUrl: payResponse.data.redirect_url,
            iframeUrl: payResponse.data.iframe_redirection_url,
            transactionId: transactionRef.id,
            orderId: orderId,
        };
    } catch (error) {
        throw new HttpsError('internal', error.message);
    }
});

exports.verifyPayment = onRequest({ cors: true }, async (req, res) => {
    try {
        const { obj, type } = req.body;

        if (type !== 'TRANSACTION') {
            return res.status(200).json({ message: 'Not a transaction' });
        }

        const { success, order, id: transactionId } = obj;

        const transactionsRef = admin.firestore().collection('transactions');
        const snapshot = await transactionsRef.where('paymobOrderId', '==', order.id.toString()).limit(1).get();

        if (snapshot.empty) {
            return res.status(404).json({ error: 'Transaction not found' });
        }

        const transactionDoc = snapshot.docs[0];
        const transactionData = transactionDoc.data();

        await transactionDoc.ref.update({
            status: success ? 'success' : 'failed',
            paymobTransactionId: transactionId.toString(),
            completedAt: admin.firestore.FieldValue.serverTimestamp(),
            paymentDetails: obj,
        });

        if (success) {
            await admin.firestore().collection('bookings').doc(transactionData.bookingId).update({
                status: 'confirmed',
                updatedAt: admin.firestore.FieldValue.serverTimestamp(),
            });
        }

        return res.status(200).json({ message: 'Payment verified' });
    } catch (error) {
        return res.status(500).json({ error: error.message });
    }
});

exports.getTransactionDetails = onCall(async (request) => {
    if (!request.auth) {
        throw new HttpsError('unauthenticated', 'User must be authenticated');
    }

    const { transactionId } = request.data;

    if (!transactionId) {
        throw new HttpsError('invalid-argument', 'Transaction ID required');
    }

    try {
        const transactionDoc = await admin.firestore().collection('transactions').doc(transactionId).get();

        if (!transactionDoc.exists) {
            throw new HttpsError('not-found', 'Transaction not found');
        }

        const transactionData = transactionDoc.data();

        if (transactionData.studentId !== request.auth.uid) {
            throw new HttpsError('permission-denied', 'Access denied');
        }

        return {
            success: true,
            transaction: {
                id: transactionDoc.id,
                ...transactionData,
            },
        };
    } catch (error) {
        throw new HttpsError('internal', error.message);
    }
});
