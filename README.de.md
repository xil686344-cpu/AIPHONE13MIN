[🇬🇧 English](README.md) · [🇮🇹 Italiano](README.it.md) · [🇪🇸 Español](README.es.md) · [🇫🇷 Français](README.fr.md) · 🇩🇪 **Deutsch**

# AIPHONE13MIN

![demo](docs/demo-de.gif)

![screenshot](docs/screenshot-de.png)

*Simulierte Vorschau: echte Screenshots nur von einem iPhone.*

Vollständig lokaler Sprachassistent für das iPhone 13 mini. Erstes SwiftUI-MVP mit:

- Aufnahme aus der UI;
- Apple-Spracherkennung im Modus `requiresOnDeviceRecognition`;
- lokaler italienischer Sprachsynthese;
- keine Server, keine Cloud, keine externen APIs;
- Struktur bereit für ein Core-ML- oder MLX-LLM.

## Wichtig

Apple Speech kann den On-Device-Weg auf nicht unterstützten Modellen, Sprachinstallationen oder Konfigurationen verweigern. Die App zeigt einen Fehler und fällt nicht auf Cloud-Erkennung zurück, weil `requiresOnDeviceRecognition` erzwungen ist.

## Projekt öffnen

Das Quellpaket ist initialisiert, braucht aber Xcode für das vollständige `.xcodeproj`:

1. Xcode auf macOS öffnen.
2. Neues iOS-App-Projekt namens `AIPHONE13MIN` erstellen, persönliche Bundle ID.
3. SwiftUI und iOS 17+ wählen.
4. Dateien aus `AIPHONE13MIN/Shared/` in die Ordner des Xcode-Projekts kopieren.
5. Signing & Capabilities → automatische Verwaltung der Signierung aktivieren.
6. iPhone 13 mini verbinden und als Ziel wählen.
7. ggf. italienische Sprache für iOS unter Einstellungen → Siri & Suchen oder Tastatur installieren.

## Nächste Integration

Das MVP antwortet durch Wiederholen der Transkription. Für ein echtes lokales LLM braucht es eine `MLX`-/Core-ML-Engine und ein quantisiertes 1–3B-Parameter-Modell, verifiziert für iOS und die ~4-GB-Speichergrenzen des iPhone 13 mini. Kein Modell enthalten, weil Gewichte spezielle Lizenz, Prüfung und Konvertierung erfordern.

## Datenschutz

Kein HTTP-Request, kein Tracking, keine Remote-Logs, keine API-Keys im Code. Das Gerät nimmt nur nach ausdrücklicher Erlaubnis auf.

## Lizenz

MIT — siehe `LICENSE`.


<p align="center">BoduareLabs ©</p>
