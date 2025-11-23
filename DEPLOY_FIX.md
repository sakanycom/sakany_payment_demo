# 🚀 Pasos para Deployar Cloud Functions

## ⚠️ El problema actual

El deploy falló porque necesitas **inicializar tu proyecto Firebase** primero.

---

## ✅ Solución Rápida

### 1. **Inicializar Firebase** (solo una vez)

```bash
firebase init
```

**Selecciona:**
- ✅ Functions
- ✅ Firestore  
- ✅ Storage
- ❌ Hosting (no necesario)

**Cuando pregunte:**
- "Use an existing project" → **SÍ**
- Selecciona tu proyecto: `sakany-r2wlhw`
- JavaScript o TypeScript → **JavaScript**
- ESLint → **NO** (para evitar errores de formato)
- Install dependencies → **SÍ**

### 2. **Deploy**

```bash
firebase deploy --only functions
```

---

## 📋 Alternativa: Crear Proyecto Firebase Nuevo

Si no tienes proyecto Firebase:

```bash
# 1. Login
firebase login

# 2. Crear proyecto
firebase projects:create

# 3. Inicializar
firebase init

# 4. Deploy
firebase deploy --only functions
```

---

## 🔧 Si ya tienes el proyecto configurado

Solo necesitas:

```bash
firebase use sakany-r2wlhw
firebase deploy --only functions
```

---

## ✨ Después del Deploy

Una vez deployado, obtendrás las URLs de tus funciones:

```
✔ functions[initiateCardPayment] Deployed
✔ functions[initiateWalletPayment] Deployed
✔ functions[verifyPayment] Deployed
✔ functions[getTransactionDetails] Deployed
```

**Copia la URL de `verifyPayment`** y configúrala como webhook en Paymob.

---

## 🎯 Resumen

1. ✅ `firebase init` (selecciona Functions, Firestore, Storage)
2. ✅ `firebase deploy --only functions`
3. ✅ Copiar URL del webhook
4. ✅ Configurar en Paymob

¡Eso es todo! 🚀
