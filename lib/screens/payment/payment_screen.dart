import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_theme.dart';
import '../../core/routes/app_routes.dart';
import '../../services/payment_service.dart';
import '../../services/firestore_service.dart';
import '../../providers/auth_provider.dart';

class PaymentScreen extends StatefulWidget {
  final String bookingId;

  const PaymentScreen({Key? key, required this.bookingId}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final PaymentService _paymentService = PaymentService();
  final FirestoreService _firestoreService = FirestoreService();

  String _selectedPaymentMethod = 'card';
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      symbol: '\$',
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Pago')),
      body: FutureBuilder(
        future: _firestoreService.getBooking(widget.bookingId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData) {
            return const Center(child: Text('Reserva no encontrada'));
          }

          final booking = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppTheme.spacingM),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Payment summary
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTheme.spacingM),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Resumen de Pago',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: AppTheme.spacingM),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Duración:'),
                            Text(
                              '${booking.durationMonths} ${booking.durationMonths == 1 ? "mes" : "meses"}',
                            ),
                          ],
                        ),
                        const SizedBox(height: AppTheme.spacingS),
                        const Divider(),
                        const SizedBox(height: AppTheme.spacingS),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total a pagar:',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            Text(
                              currencyFormat.format(booking.totalAmount),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: AppTheme.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppTheme.spacingL),

                // Payment method selection
                Text(
                  'Método de Pago',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppTheme.spacingM),

                _buildPaymentMethodCard(
                  value: 'card',
                  icon: Icons.credit_card,
                  title: 'Tarjeta de Crédito/Débito',
                  subtitle: 'Visa, Mastercard, American Express',
                ),

                const SizedBox(height: AppTheme.spacingM),

                _buildPaymentMethodCard(
                  value: 'wallet',
                  icon: Icons.account_balance_wallet,
                  title: 'Wallet Digital',
                  subtitle: 'Vodafone Cash, etc.',
                ),

                const SizedBox(height: AppTheme.spacingXL),

                // Pay button
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed:
                        _isProcessing ? null : () => _handlePayment(booking),
                    child: _isProcessing
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Proceder al Pago'),
                  ),
                ),

                const SizedBox(height: AppTheme.spacingM),

                // Security notice
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      size: 16,
                      color: AppTheme.textSecondaryColor,
                    ),
                    const SizedBox(width: AppTheme.spacingXS),
                    Text(
                      'Pago seguro con Paymob',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.textSecondaryColor,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPaymentMethodCard({
    required String value,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final isSelected = _selectedPaymentMethod == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPaymentMethod = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(AppTheme.spacingM),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryColor.withOpacity(0.1)
              : Colors.transparent,
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : Colors.grey.shade300,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(AppTheme.radiusM),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected
                  ? AppTheme.primaryColor
                  : AppTheme.textSecondaryColor,
            ),
            const SizedBox(width: AppTheme.spacingM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: isSelected
                              ? AppTheme.primaryColor
                              : AppTheme.textPrimaryColor,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textSecondaryColor,
                        ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppTheme.primaryColor),
          ],
        ),
      ),
    );
  }

  Future<void> _handlePayment(booking) async {
    setState(() {
      _isProcessing = true;
    });

    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);

      // Billing data
      final billingData = {
        'first_name': authProvider.userModel?.name ?? 'User',
        'last_name': '',
        'email': authProvider.firebaseUser!.email ?? '',
        'phone_number': authProvider.userModel?.phoneNumber ?? '01000000000',
        'apartment': 'NA',
        'floor': 'NA',
        'street': 'NA',
        'building': 'NA',
        'shipping_method': 'NA',
        'postal_code': 'NA',
        'city': 'NA',
        'country': 'NA',
        'state': 'NA',
      };

      if (_selectedPaymentMethod == 'card') {
        // Card payment via Cloud Function
        final result = await _paymentService.initiateCardPayment(
          amount: booking.totalAmount,
          currency: 'EGP',
          billingData: billingData,
          bookingId: widget.bookingId,
        );

        if (!mounted) return;

        if (result['success']) {
          // Navigate to WebView for payment
          final paymentSuccess = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => PaymentWebView(url: result['iframeUrl']),
            ),
          );

          if (paymentSuccess == true) {
            // Payment successful - navigate to confirmation
            Navigator.of(context).pushReplacementNamed(
              AppRoutes.paymentConfirmation,
              arguments: {
                'bookingId': widget.bookingId,
                'transactionId': result['transactionId'],
              },
            );
          }
        }
      } else {
        // Wallet payment via Cloud Function
        // TODO: Add mobile number input dialog
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Pago con wallet: Por favor ingresa tu número de teléfono',
            ),
            backgroundColor: AppTheme.infoColor,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al procesar el pago: $e'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }
}

class PaymentWebView extends StatefulWidget {
  final String url;

  const PaymentWebView({Key? key, required this.url}) : super(key: key);

  @override
  State<PaymentWebView> createState() => _PaymentWebViewState();
}

class _PaymentWebViewState extends State<PaymentWebView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            // Check if payment is complete
            if (url.contains('success') || url.contains('callback')) {
              Navigator.of(context).pop(true);
            } else if (url.contains('fail') || url.contains('error')) {
              Navigator.of(context).pop(false);
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pago Seguro')),
      body: WebViewWidget(controller: _controller),
    );
  }
}
