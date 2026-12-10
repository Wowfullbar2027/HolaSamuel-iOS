# Hola Samuel (App Nativa iOS - SwiftUI)

App nativa de iOS construida con SwiftUI, `AVAudioEngine` (síntesis procedural de micro-sonidos y tonos), `AVSpeechSynthesizer` (saludo por voz) y `CoreHaptics` (vibración táctil sincronizada), compilada automáticamente en la nube con GitHub Actions (`macos-latest`).

## Cómo compilar e instalar en tu iPhone desde Windows

1. **Subir a GitHub:**
   ```powershell
   git init -b main
   git add .
   git commit -m "Initial Hola Samuel native iOS app"
   git remote add origin https://github.com/TU_USUARIO/HolaSamuel-iOS.git
   git push -u origin main
   ```
2. **Descargar el `.ipa` compilado:**
   - Entra a la pestaña **Actions** de tu repo en GitHub.
   - Abre la ejecución **Build iOS IPA (Hola Samuel)** y descarga el artifact **`HolaSamuel-IPA`** (`HolaSamuel.ipa`).
3. **Firmar e instalar en tu iPhone 12 (Windows):**
   - Abre **Sideloadly** (o **AltStore**), arrastra `HolaSamuel.ipa`, ingresa tu Apple ID gratuito y haz clic en **Start**.
   - En tu iPhone, si es la primera vez con tu Apple ID, confía en el certificado en `Ajustes > General > VPN y gestión de dispositivos`.
