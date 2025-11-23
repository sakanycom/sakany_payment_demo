# Rentas Estudiantiles - Student Rental Application

Una aplicación Flutter completa para rentas estudiantiles con Firebase, OpenStreetMap y Paymob.

## 🚀 Características

- ✅ Autenticación con Email/Password y Google Sign-In
- 🏠 Búsqueda y filtrado de propiedades
- 🗺️ Integración con OpenStreetMap
- 💳 Pagos seguros con Paymob
- 💬 Sistema de mensajería (próximamente)
- ⭐ Sistema de reseñas y calificaciones
- 📱 Compatible con Android, iOS y Web

## 📋 Requisitos Previos

- Flutter SDK (>=3.0.0)
- Dart SDK
- Firebase Project
- Paymob Account (para pagos)

## 🛠️ Configuración

### 1. Instalar Dependencias

```bash
flutter pub get
```

### 2. Configurar Firebase

1. Crea un proyecto en [Firebase Console](https://console.firebase.google.com/)
2. Agrega las aplicaciones (Android, iOS, Web)
3. Descarga los archivos de configuración:
   - Android: `google-services.json` → `android/app/`
   - iOS: `GoogleService-Info.plist` → `ios/Runner/`
   - Web: Configura en `web/index.html`

4. Habilita los servicios en Firebase:
   - Authentication (Email/Password y Google)
   - Cloud Firestore
   - Storage
   - Cloud Messaging (opcional)

### 3. Configurar Paymob

1. Crea una cuenta en [Paymob](https://accept.paymob.com/)
2. Obtén tus credenciales:
   - API Key
   - Integration ID (Card)
   - Integration ID (Wallet)
   - iFrame ID

3. Configura en `lib/services/payment_service.dart`:

```dart
final paymentService = PaymentService();
paymentService.configure(
  apiKey: 'TU_API_KEY',
  integrationIdCard: 'TU_INTEGRATION_ID_CARD',
  integrationIdWallet: 'TU_INTEGRATION_ID_WALLET',
  iframeId: 'TU_IFRAME_ID',
);
```

### 4. Configurar Permisos

#### Android (`android/app/src/main/AndroidManifest.xml`)

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```

#### iOS (`ios/Runner/Info.plist`)

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Necesitamos tu ubicación para mostrar propiedades cercanas</string>
<key>NSCameraUsageDescription</key>
<string>Necesitamos acceso a la cámara para tomar fotos de propiedades</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Necesitamos acceso a tus fotos para subir imágenes de propiedades</string>
```

## 🏃 Ejecutar la Aplicación

### Android/iOS
```bash
flutter run
```

### Web
```bash
flutter run -d chrome
```

## 📁 Estructura del Proyecto

```
lib/
├── core/
│   ├── constants/      # Constantes de la app
│   ├── routes/         # Configuración de rutas
│   ├── theme/          # Tema y estilos
│   └── utils/          # Utilidades
├── models/             # Modelos de datos
├── providers/          # State management (Provider)
├── screens/            # Pantallas de la app
│   ├── auth/          # Autenticación
│   ├── home/          # Inicio
│   ├── properties/    # Propiedades
│   ├── booking/       # Reservas
│   ├── payment/       # Pagos
│   ├── dashboard/     # Dashboards
│   ├── profile/       # Perfil
│   ├── messages/      # Mensajes
│   └── ...
├── services/          # Servicios (Firebase, Paymob, etc.)
└── widgets/           # Widgets reutilizables
```

## 🔥 Firestore Collections

- `users` - Información de usuarios
- `properties` - Propiedades disponibles
- `bookings` - Reservas
- `reviews` - Reseñas y calificaciones
- `messages` - Mensajes
- `conversations` - Conversaciones
- `transactions` - Transacciones de pago

## 🎨 Características de UI

- Diseño moderno con Material Design 3
- Tema claro y oscuro
- Animaciones suaves
- Responsive design
- Gradientes y sombras personalizadas

## 🔐 Seguridad

- Autenticación segura con Firebase
- Validación de formularios
- Pagos seguros con Paymob
- Reglas de seguridad de Firestore (por configurar)

## 📱 Plataformas Soportadas

- ✅ Android
- ✅ iOS
- ✅ Web

## 🚧 Próximas Características

- [ ] Chat en tiempo real
- [ ] Notificaciones push
- [ ] Soporte multi-idioma
- [ ] Modo offline
- [ ] Panel de administración completo
- [ ] Analytics

## 📝 Notas Importantes

1. **Firebase**: Debes configurar Firebase antes de ejecutar la app
2. **Paymob**: Las API keys de Paymob deben configurarse para procesar pagos
3. **Permisos**: Asegúrate de configurar los permisos necesarios para cada plataforma
4. **Pantallas Stub**: Algunas pantallas están implementadas como stubs y requieren desarrollo adicional

## 🤝 Contribuir

Este es un proyecto de demostración. Para uso en producción, se recomienda:

- Implementar reglas de seguridad de Firebase
- Agregar tests unitarios e de integración
- Implementar manejo de errores más robusto
- Agregar logging y analytics
- Optimizar el rendimiento

## 📄 Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

## 👨‍💻 Autor

Creado con ❤️ para estudiantes que buscan vivienda
