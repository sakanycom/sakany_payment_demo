# 🚀 Guía de Deployment - Firebase Cloud Functions

## 📋 Requisitos Previos

- Node.js 18 o superior instalado
- Firebase CLI instalado
- Proyecto Firebase configurado

---

## 🔧 Instalación de Firebase CLI

```bash
npm install -g firebase-tools
```

Verificar instalación:
```bash
firebase --version
```

---

## 🔐 Autenticación

```bash
firebase login
```

---

## 📁 Inicializar Firebase (Si no está inicializado)

```bash
cd c:\Users\mahmu\.gemini\antigravity\scratch\sakany_payment_demo
firebase init
```

Selecciona:
- ✅ Functions
- ✅ Firestore
- ✅ Storage

---

## 📦 Instalar Dependencias de Cloud Functions

```bash
cd functions
npm install
```

---

## 🧪 Probar Localmente (Opcional)

```bash
# Desde la carpeta raíz del proyecto
firebase emulators:start
```

Esto iniciará:
- Functions emulator
- Firestore emulator
- Auth emulator

---

## 🚀 Deploy de Cloud Functions

### Deploy todas las funciones:

```bash
# Desde la carpeta raíz del proyecto
firebase deploy --only functions
```

### Deploy una función específica:

```bash
firebase deploy --only functions:initiateCardPayment
firebase deploy --only functions:initiateWalletPayment
firebase deploy --only functions:verifyPayment
```

---

## 📊 Funciones Creadas

### 1. `initiateCardPayment` (Callable)
- **Tipo**: HTTPS Callable Function
- **Autenticación**: Requerida
- **Parámetros**:
  ```javascript
  {
    amount: number,
    currency: string,
    billingData: object,
    bookingId: string
  }
  ```
- **Retorna**:
  ```javascript
  {
    success: boolean,
    iframeUrl: string,
    transactionId: string,
    orderId: string
  }
  ```

### 2. `initiateWalletPayment` (Callable)
- **Tipo**: HTTPS Callable Function
- **Autenticación**: Requerida
- **Parámetros**:
  ```javascript
  {
    amount: number,
    currency: string,
    billingData: object,
    mobileNumber: string,
    bookingId: string
  }
  ```

### 3. `verifyPayment` (HTTP Request)
- **Tipo**: HTTPS Request (Webhook)
- **Autenticación**: No requerida (Paymob webhook)
- **URL**: `https://REGION-PROJECT_ID.cloudfunctions.net/verifyPayment`
- **Método**: POST

### 4. `getTransactionDetails` (Callable)
- **Tipo**: HTTPS Callable Function
- **Autenticación**: Requerida
- **Parámetros**:
  ```javascript
  {
    transactionId: string
  }
  ```

---

## 🔗 Configurar Webhook en Paymob

1. Ve a tu dashboard de Paymob
2. Navega a Settings → Webhooks
3. Agrega la URL del webhook:
   ```
   https://REGION-PROJECT_ID.cloudfunctions.net/verifyPayment
   ```
4. Selecciona eventos: `Transaction Response`

---

## 🔍 Ver Logs

```bash
# Ver logs en tiempo real
firebase functions:log

# Ver logs de una función específica
firebase functions:log --only initiateCardPayment
```

---

## 📝 Variables de Entorno (Opcional)

Si quieres usar variables de entorno en lugar de hardcodear las API keys:

```bash
# Configurar variables
firebase functions:config:set paymob.api_key="TU_API_KEY"
firebase functions:config:set paymob.integration_card="5244754"
firebase functions:config:set paymob.integration_wallet="5244769"
firebase functions:config:set paymob.iframe_card="952098"
firebase functions:config:set paymob.iframe_wallet="952102"

# Ver configuración
firebase functions:config:get

# Usar en el código
const apiKey = functions.config().paymob.api_key;
```

Luego actualiza `functions/index.js`:
```javascript
const PAYMOB_API_KEY = functions.config().paymob.api_key;
const PAYMOB_INTEGRATION_ID_CARD = functions.config().paymob.integration_card;
// etc...
```

---

## 🔄 Actualizar Funciones

Después de hacer cambios en `functions/index.js`:

```bash
firebase deploy --only functions
```

---

## 💰 Costos

Firebase Cloud Functions tiene un tier gratuito:
- **2M invocaciones/mes** gratis
- **400,000 GB-segundos** gratis
- **200,000 CPU-segundos** gratis

Después del tier gratuito, se cobra por uso.

---

## ✅ Verificar Deployment

1. Ve a [Firebase Console](https://console.firebase.google.com/)
2. Selecciona tu proyecto
3. Ve a "Functions"
4. Deberías ver 4 funciones desplegadas:
   - ✅ initiateCardPayment
   - ✅ initiateWalletPayment
   - ✅ verifyPayment
   - ✅ getTransactionDetails

---

## 🧪 Probar las Funciones

### Desde Flutter:

La app ya está configurada para usar las Cloud Functions automáticamente.

### Desde Firebase Console:

1. Ve a Functions
2. Selecciona una función
3. Click en "Testing"
4. Ingresa datos de prueba
5. Click en "Run"

---

## 🐛 Troubleshooting

### Error: "Firebase CLI not found"
```bash
npm install -g firebase-tools
```

### Error: "Not authorized"
```bash
firebase login --reauth
```

### Error: "Functions deployment failed"
- Verifica que Node.js 18+ esté instalado
- Verifica que `functions/package.json` exista
- Ejecuta `npm install` en la carpeta `functions`

### Error: "CORS issues"
- Las funciones ya tienen CORS configurado
- Verifica que estés usando `httpsCallable` para funciones callable

---

## 📚 Recursos

- [Firebase Functions Docs](https://firebase.google.com/docs/functions)
- [Paymob API Docs](https://docs.paymob.com/)
- [Cloud Functions Pricing](https://firebase.google.com/pricing)

---

## ✨ ¡Listo!

Tus Cloud Functions están configuradas y listas para procesar pagos de forma segura.

**Ventajas de usar Cloud Functions:**
- ✅ API keys seguras en el servidor
- ✅ Validación centralizada
- ✅ Webhooks para verificación automática
- ✅ Logs y monitoreo
- ✅ Escalabilidad automática
