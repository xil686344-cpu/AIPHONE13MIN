[🇬🇧 English](README.md) · [🇮🇹 Italiano](README.it.md) · 🇪🇸 **Español** · [🇫🇷 Français](README.fr.md) · [🇩🇪 Deutsch](README.de.md)

# AIPHONE13MIN

![demo](docs/demo-es.gif)

![screenshot](docs/screenshot-es.png)

*Vista previa simulada: capturas reales solo desde un iPhone.*

Asistente de voz iOS totalmente local para iPhone 13 mini. Primer MVP en SwiftUI con:

- grabación desde la UI;
- reconocimiento de voz de Apple en modo `requiresOnDeviceRecognition`;
- síntesis de voz italiana local;
- sin servidores, sin nube y sin APIs externas;
- estructura lista para integrar un LLM Core ML o MLX.

## Importante

Apple Speech puede rechazar la vía on-device en modelos, instalaciones de idioma o configuraciones no compatibles. La app muestra un error y no recurre al reconocimiento en la nube porque `requiresOnDeviceRecognition` está forzado.

## Abrir el proyecto

El paquete fuente está inicializado, pero requiere Xcode para crear el `.xcodeproj` completo:

1. Abre Xcode en macOS.
2. Crea un nuevo proyecto iOS App llamado `AIPHONE13MIN`, Bundle ID personal.
3. Selecciona SwiftUI e iOS 17+.
4. Copia los archivos de `AIPHONE13MIN/Shared/` en las carpetas del proyecto Xcode.
5. Activa Signing & Capabilities → gestionar la firma automáticamente.
6. Conecta y selecciona iPhone 13 mini como destino.
7. Instala el idioma italiano para iOS en Ajustes → Siri y Buscar o teclado si es necesario.

## Próxima integración

El MVP responde repitiendo la transcripción. Para convertirlo en un verdadero LLM local hay que integrar un motor `MLX`/Core ML y un modelo cuantizado de 1–3B parámetros verificado para iOS y los límites de ~4 GB de memoria del iPhone 13 mini. No se incluye ningún modelo porque los pesos requieren licencia, verificación y conversión específicas.

## Privacidad

No hay solicitudes HTTP, rastreo, registros remotos ni claves API en el código. El dispositivo solo graba tras permiso explícito.

## Licencia

MIT — ver `LICENSE`.


<p align="center">BoduareLabs ©</p>
