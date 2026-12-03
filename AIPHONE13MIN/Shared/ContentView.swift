import SwiftUI

struct ContentView: View {
    @StateObject private var assistant = LocalVoiceAssistant()

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                ZStack {
                    Circle()
                        .fill(assistant.isListening ? .red.opacity(0.18) : .blue.opacity(0.12))
                        .frame(width: 220, height: 220)
                    Circle()
                        .fill(assistant.isListening ? .red : .blue)
                        .frame(width: 156, height: 156)
                    Image(systemName: assistant.isListening ? "waveform" : "mic.fill")
                        .font(.system(size: 54, weight: .semibold))
                        .foregroundStyle(.white)
                }
                .accessibilityLabel(assistant.isListening ? "Registrazione in corso" : "Premi per parlare")

                Text(assistant.status)
                    .font(.headline)
                    .multilineTextAlignment(.center)

                if !assistant.transcript.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Hai detto")
                            .font(.caption).foregroundStyle(.secondary)
                        Text(assistant.transcript)
                            .font(.title3)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
                }

                if !assistant.answer.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Risposta")
                            .font(.caption).foregroundStyle(.secondary)
                        Text(assistant.answer)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
                }

                Spacer()

                Button {
                    Task { await assistant.toggleListening() }
                } label: {
                    Label(assistant.isListening ? "Interrompi" : "Parla", systemImage: assistant.isListening ? "stop.fill" : "mic.fill")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                }
                .buttonStyle(.borderedProminent)
                .tint(assistant.isListening ? .red : .blue)
            }
            .padding()
            .navigationTitle("AiPhone 13 Mini")
        }
    }
}
