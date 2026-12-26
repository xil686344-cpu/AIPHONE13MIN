🇬🇧 **English** · [🇮🇹 Italiano](README.it.md) · [🇪🇸 Español](README.es.md) · [🇫🇷 Français](README.fr.md) · [🇩🇪 Deutsch](README.de.md)

# AIPHONE13MIN

![demo](docs/demo-en.gif)

![screenshot](docs/screenshot-en.png)

*Simulated preview: real screenshots only from an iPhone.*

Fully local voice assistant for iPhone 13 mini. First SwiftUI MVP with:

- recording from the UI;
- Apple speech recognition in `requiresOnDeviceRecognition` mode;
- local Italian voice synthesis;
- no servers, no cloud, no external APIs;
- structure ready to plug in a Core ML or MLX LLM.

## Important

Apple Speech may refuse the on-device path on unsupported models, language installs or configurations. The app shows an error and does not fall back to cloud recognition because `requiresOnDeviceRecognition` is enforced.

## Opening the project

The source package is initialized, but it requires Xcode to create the full `.xcodeproj`:

1. Open Xcode on macOS.
2. Create a new iOS App project named `AIPHONE13MIN`, personal Bundle ID.
3. Select SwiftUI and iOS 17+.
4. Copy the files from `AIPHONE13MIN/Shared/` into the Xcode project folders.
5. Enable Signing & Capabilities → Automatically manage signing.
6. Connect and select iPhone 13 mini as destination.
7. Install the Italian language for iOS in Settings → Siri & Search or keyboard if needed.

## Next integration

The MVP answers by repeating the transcription. To turn it into a real local LLM you need to integrate an `MLX`/Core ML engine and a quantized 1–3B-parameter model verified for iOS and the iPhone 13 mini's ~4 GB memory limits. No model is included because weights require specific licensing, verification and conversion.

## Privacy

No HTTP requests, tracking, remote logs or API keys exist in the code. The device records only after explicit permission.

## License

MIT — see `LICENSE`.


<p align="center">BoduareLabs ©</p>

## Linea base di pensiero — metodo "Ruoli, non contenitori" (2026-12-26)
Vedi `METODO-LINEA-BASE.md` nella root di questa repo (testo completo, 8 fasi).
Attivala con: "applica la linea base" / "brainstorming vero" / "non e' il massimo".
Regola: classifica prima i vincoli (H hard / E engineering / C convenzionale / I ignoto), separa i ruoli dai contenitori, prototipo minimo con soglia scritta prima. Ogni "impossibile" va datato: "impossibile con [strumenti] al [data]".
