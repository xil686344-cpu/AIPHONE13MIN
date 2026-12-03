[🇬🇧 English](README.md) · 🇮🇹 **Italiano** · [🇪🇸 Español](README.es.md) · [🇫🇷 Français](README.fr.md) · [🇩🇪 Deutsch](README.de.md)

# AIPHONE13MIN

![demo](docs/demo-it.gif)

![screenshot](docs/screenshot-it.png)

*Anteprima simulata: screenshot veri solo da iPhone.*

Assistente vocale iOS completamente locale per iPhone 13 mini. Primo MVP SwiftUI con:

- registrazione dalla UI;
- riconoscimento vocale Apple in modalità `requiresOnDeviceRecognition`;
- sintesi vocale italiana locale;
- nessun server, nessun cloud e nessuna API esterna;
- struttura pronta per integrare un LLM Core ML o MLX.

## Importante

Apple Speech può rifiutare il percorso on-device su modelli/installazioni linguistiche o configurazioni non supportate. L'app mostra un errore e non effettua fallback a riconoscimento cloud perché `requiresOnDeviceRecognition` è forzato.

## Aprire il progetto

Il pacchetto source è inizializzato, ma richiede Xcode per creare il `.xcodeproj` completo:

1. Apri Xcode su macOS.
2. Crea un nuovo progetto iOS App chiamato `AIPHONE13MIN`, Bundle ID personale.
3. Seleziona SwiftUI e iOS 17+.
4. Copia i file da `AIPHONE13MIN/Shared/` nelle cartelle del progetto Xcode.
5. Attiva Signing & Capabilities → Automaticamente gestisci firma.
6. Collega e seleziona iPhone 13 mini come destinazione.
7. Installa lingua italiana per iOS in Impostazioni → Siri e Ricerche o tastiera se necessario.

## Prossima integrazione

L'MVP restituisce come risposta una ripetizione della trascrizione. Per trasformarlo in un vero LLM locale serve integrare un engine `MLX`/Core ML e un modello da 1–3B parametri quantizzato, verificato per iOS e per i limiti dei 4 GB circa di memoria dell'iPhone 13 mini. Nessun modello è incluso perché i pesi richiedono una licenza, verifica e conversione specifiche.

## Privacy

Nessuna richiesta HTTP, traccia, log remoto o chiave API è presente nel codice. Il dispositivo può registrare solo dopo il permesso esplicito.

## Licenza

MIT — vedi `LICENSE`.

<p align="center">BoduareLabs ©</p>
