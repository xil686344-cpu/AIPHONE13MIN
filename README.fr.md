[🇬🇧 English](README.md) · [🇮🇹 Italiano](README.it.md) · [🇪🇸 Español](README.es.md) · 🇫🇷 **Français** · [🇩🇪 Deutsch](README.de.md)

# AIPHONE13MIN

![demo](docs/demo-fr.gif)

![screenshot](docs/screenshot-fr.png)

*Aperçu simulé : captures réelles uniquement depuis un iPhone.*

Assistant vocal iOS entièrement local pour iPhone 13 mini. Premier MVP SwiftUI avec :

- enregistrement depuis l'UI ;
- reconnaissance vocale Apple en mode `requiresOnDeviceRecognition` ;
- synthèse vocale italienne locale ;
- ni serveurs, ni cloud, ni APIs externes ;
- structure prête pour intégrer un LLM Core ML ou MLX.

## Important

Apple Speech peut refuser la voie on-device sur modèles, installations linguistiques ou configurations non pris en charge. L'app affiche une erreur et ne bascule pas vers la reconnaissance cloud car `requiresOnDeviceRecognition` est forcé.

## Ouvrir le projet

Le paquet source est initialisé, mais il faut Xcode pour créer le `.xcodeproj` complet :

1. Ouvre Xcode sur macOS.
2. Crée un nouveau projet iOS App nommé `AIPHONE13MIN`, Bundle ID personnel.
3. Sélectionne SwiftUI et iOS 17+.
4. Copie les fichiers de `AIPHONE13MIN/Shared/` dans les dossiers du projet Xcode.
5. Active Signing & Capabilities → gérer la signature automatiquement.
6. Branche et sélectionne iPhone 13 mini comme destination.
7. Installe la langue italienne pour iOS dans Réglages → Siri et recherche ou clavier si besoin.

## Prochaine intégration

Le MVP répond en répétant la transcription. Pour en faire un vrai LLM local, il faut intégrer un moteur `MLX`/Core ML et un modèle quantisé de 1–3B paramètres vérifié pour iOS et les limites d'environ 4 Go de mémoire de l'iPhone 13 mini. Aucun modèle n'est inclus car les poids exigent licence, vérification et conversion spécifiques.

## Confidentialité

Aucune requête HTTP, traçage, log distant ni clé API dans le code. L'appareil n'enregistre qu'après permission explicite.

## Licence

MIT — voir `LICENSE`.


<p align="center">BoduareLabs ©</p>
