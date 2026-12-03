import Foundation
import Speech
import AVFoundation

@MainActor
final class LocalVoiceAssistant: NSObject, ObservableObject {
    @Published var isListening = false
    @Published var status = "Pronto"
    @Published var transcript = ""
    @Published var answer = ""

    private let synthesizer = AVSpeechSynthesizer()

    private var speechRecognizer: SFSpeechRecognizer? {
        SFSpeechRecognizer(locale: Locale(identifier: "it-IT"))
    }

    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private let audioEngine = AVAudioEngine()

    func toggleListening() async {
        if isListening {
            stopListening()
        } else {
            await startListening()
        }
    }

    private func startListening() async {
        answer = ""
        transcript = ""

        guard let recognizer = speechRecognizer, recognizer.isAvailable else {
            status = "Riconoscimento vocale non disponibile"
            return
        }

        let speechPermission = await requestSpeechPermission()
        guard speechPermission else {
            status = "Permesso microfono/riconoscimento negato"
            return
        }

        guard await requestMicrophonePermission() else {
            status = "Accesso al microfono negato"
            return
        }

        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playAndRecord, mode: .spokenAudio, options: [.defaultToSpeaker])
            try session.setActive(true, options: .notifyOthersOnDeactivation)

            recognitionRequest = SFSpeechAudioBufferRecognitionRequest()
            guard let recognitionRequest else { return }
            recognitionRequest.shouldReportPartialResults = true
            recognitionRequest.requiresOnDeviceRecognition = true

            let input = audioEngine.inputNode
            let format = input.outputFormat(forBus: 0)

            recognitionTask = recognizer.recognitionTask(with: recognitionRequest) { [weak self] result, error in
                guard let self else { return }
                if let result {
                    Task { @MainActor in
                        self.transcript = result.bestTranscription.formattedString
                    }
                }

                if let error {
                    Task { @MainActor in
                        self.status = "Errore: \(error.localizedDescription)"
                        self.stopListening()
                    }
                } else if result?.isFinal == true {
                    Task { @MainActor in
                        self.finishRecognition()
                    }
                }
            }

            input.installTap(onBus: 0, bufferSize: 1024, format: format) { [weak self] buffer, _ in
                self?.recognitionRequest?.append(buffer)
            }

            audioEngine.prepare()
            try audioEngine.start()
            isListening = true
            status = "Ascolto… parla ora"
        } catch {
            status = "Impossibile avviare il microfono: \(error.localizedDescription)"
        }
    }

    private func requestSpeechPermission() async -> Bool {
        await withCheckedContinuation { continuation in
            SFSpeechRecognizer.requestAuthorization { status in
                continuation.resume(returning: status == .authorized)
            }
        }
    }

    private func requestMicrophonePermission() async -> Bool {
        await withCheckedContinuation { continuation in
            AVAudioApplication.requestRecordPermission { granted in
                continuation.resume(returning: granted)
            }
        }
    }

    private func finishRecognition() {
        stopListening()
        let prompt = transcript.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !prompt.isEmpty else {
            status = "Non ho sentito nulla"
            return
        }

        // MVP privacy-safe reply. Replace this block with an on-device Core ML/MLX model.
        answer = "Hai detto: \(prompt)"
        status = "Risposta pronta"
        speak(answer)
    }

    private func stopListening() {
        if audioEngine.isRunning {
            audioEngine.stop()
            audioEngine.inputNode.removeTap(onBus: 0)
        }
        recognitionRequest?.endAudio()
        recognitionRequest = nil
        recognitionTask?.cancel()
        recognitionTask = nil
        isListening = false
        if status == "Ascolto… parla ora" {
            status = "Elaborazione locale"
        }
    }

    private func speak(_ text: String) {
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "it-IT")
        utterance.rate = AVSpeechUtteranceDefaultSpeechRate
        synthesizer.speak(utterance)
    }
}
