# 🚀 Guía de Configuración y Ejecución

## ✅ Paymob - CONFIGURADO

Las API keys de Paymob ya están configuradas en el código:
- ✅ API Key
- ✅ Integration ID Card: 5244754
- ✅ Integration ID Wallet: 5244769
- ✅ iFrame ID Card: 952098
- ✅ iFrame ID Wallet: 952102

---

## 🔥 Firebase - PENDIENTE

### Paso 1: Crear Proyecto Firebase

1. Ve a [Firebase Console](https://console.firebase.google.com/)
2. Clic en "Agregar proyecto"
3. Nombre: `rentas-estudiantiles` (o el que prefieras)
4. Sigue los pasos del asistente

### Paso 2: Configurar Aplicaciones

#### Para Android:

1. En Firebase Console → Agregar app → Android
2. Package name: `com.example.sakany_payment_demo`
3. Descargar `google-services.json`
4. Colocar en: `android/app/google-services.json`

#### Para iOS:

1. En Firebase Console → Agregar app → iOS
2. Bundle ID: `com.example.sakanyPaymentDemo`
3. Descargar `GoogleService-Info.plist`
4. Colocar en: `ios/Runner/GoogleService-Info.plist`

#### Para Web:

1. En Firebase Console → Agregar app → Web
2. Copiar la configuración
3. Pegar en `web/index.html` (ver ejemplo abajo)

### Paso 3: Habilitar Servicios Firebase

En Firebase Console, habilita:

1. **Authentication**
   - Email/Password ✅
   - Google ✅

2. **Cloud Firestore**
   - Crear base de datos
   - Modo: Producción (cambiar reglas después)

3. **Storage**
   - Crear bucket
   - Reglas por defecto

4. **Cloud Messaging** (opcional)
   - Para notificaciones push

### Paso 4: Configuración Web

Edita `web/index.html` y agrega tu configuración Firebase:

```html
<script>
  // Tu configuración de Firebase
  const firebaseConfig = {
    apiKey: "TU_API_KEY",
    authDomain: "tu-proyecto.firebaseapp.com",
    projectId: "tu-proyecto",
    storageBucket: "tu-proyecto.appspot.com",
    messagingSenderId: "123456789",
    appId: "1:123456789:web:abc123"
  };
  
  // No cambiar esto
  firebase.initializeApp(firebaseConfig);
</script>
```

---

## 📱 Ejecutar la Aplicación

### Opción 1: Si Flutter está instalado

```bash
# Instalar dependencias
flutter pub get

# Ejecutar en Android/iOS
flutter run

# Ejecutar en Web
flutter run -d chrome
```

### Opción 2: Si Flutter NO está instalado

1. **Instalar Flutter:**
   - Descargar de: https://flutter.dev/docs/get-started/install
   - Agregar al PATH
   - Ejecutar: `flutter doctor`

2. **Luego ejecutar:**
   ```bash
   flutter pub get
   flutter run
   ```

---

## 🔧 Reglas de Seguridad Firebase

### Firestore Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == userId;
    }
    
    // Properties
    match /properties/{propertyId} {
      allow read: if true;
      allow create: if request.auth != null;
      allow update, delete: if request.auth.uid == resource.data.landlordId;
    }
    
    // Bookings
    match /bookings/{bookingId} {
      allow read: if request.auth != null && 
        (request.auth.uid == resource.data.studentId || 
         request.auth.uid == resource.data.landlordId);
      allow create: if request.auth != null;
      allow update: if request.auth != null;
    }
    
    // Reviews
    match /reviews/{reviewId} {
      allow read: if true;
      allow create: if request.auth != null;
      allow update, delete: if request.auth.uid == resource.data.studentId;
    }
    
    // Messages
    match /messages/{messageId} {
      allow read, write: if request.auth != null;
    }
    
    // Transactions
    match /transactions/{transactionId} {
      allow read: if request.auth != null && 
        request.auth.uid == resource.data.studentId;
      allow create, update: if request.auth != null;
    }
  }
}
```

### Storage Rules

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /users/{userId}/{allPaths=**} {
      allow read: if true;
      allow write: if request.auth.uid == userId;
    }
    
    match /properties/{propertyId}/{allPaths=**} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

---

## ✅ Checklist de Configuración

- [ ] Proyecto Firebase creado
- [ ] App Android agregada
- [ ] `google-services.json` descargado y colocado
- [ ] App iOS agregada (si usas iOS)
- [ ] `GoogleService-Info.plist` descargado y colocado
- [ ] App Web agregada
- [ ] Configuración web en `index.html`
- [ ] Authentication habilitado (Email + Google)
- [ ] Cloud Firestore creado
- [ ] Storage habilitado
- [ ] Reglas de seguridad configuradas
- [ ] Paymob configurado ✅
- [ ] Dependencias instaladas (`flutter pub get`)

---

## 🐛 Solución de Problemas

### Error: "Flutter not found"
- Instalar Flutter SDK
- Agregar al PATH del sistema

### Error: "google-services.json not found"
- Verificar que el archivo esté en `android/app/`
- Nombre exacto: `google-services.json`

### Error: Firebase no inicializa
- Verificar configuración en `web/index.html`
- Verificar que los servicios estén habilitados en Firebase Console

### Error: Paymob payment fails
- Verificar que las API keys sean correctas
- Verificar conexión a internet
- Revisar logs de Paymob

---

## 📞 Soporte

Si tienes problemas:
1. Revisa los logs: `flutter run --verbose`
2. Verifica Firebase Console
3. Revisa la documentación de Flutter
4. Revisa la documentación de Paymob

---

## 🎉 ¡Listo!

Una vez completada la configuración, tu app estará lista para:
- ✅ Autenticación de usuarios
- ✅ Gestión de propiedades
- ✅ Reservas
- ✅ Pagos con Paymob
- ✅ Mapas con OpenStreetMap
- ✅ Y mucho más!
