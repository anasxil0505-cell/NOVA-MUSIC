import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @StateObject private var audio = AudioPlayer()
    @State private var showingImporter = false

    private let background = Color(red: 0.035, green: 0.045, blue: 0.10)
    private let accent = Color(red: 0.30, green: 0.78, blue: 1.0)

    var body: some View {
        ZStack {
            LinearGradient(colors: [background, Color(red: 0.10, green: 0.06, blue: 0.20)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 28) {
                header

                Spacer(minLength: 8)

                ZStack {
                    RoundedRectangle(cornerRadius: 36)
                        .fill(LinearGradient(colors: [Color.blue.opacity(0.35), Color.purple.opacity(0.35)],
                                             startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(width: 270, height: 270)
                        .overlay {
                            RoundedRectangle(cornerRadius: 36)
                                .stroke(accent.opacity(0.55), lineWidth: 1)
                        }
                    Image(systemName: "waveform")
                        .font(.system(size: 92, weight: .light))
                        .foregroundStyle(.white)
                        .shadow(color: accent.opacity(0.8), radius: 22)
                }

                VStack(spacing: 8) {
                    Text(audio.title)
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                        .lineLimit(1)
                        .frame(maxWidth: .infinity)
                    Text(audio.message)
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.60))
                }

                VStack(spacing: 8) {
                    Slider(value: Binding(
                        get: { audio.progress },
                        set: { audio.seek(to: $0) }
                    ), in: 0...max(audio.duration, 1))
                    .tint(accent)

                    HStack {
                        Text(audio.formattedTime(audio.progress))
                        Spacer()
                        Text(audio.formattedTime(audio.duration))
                    }
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(.white.opacity(0.65))
                }

                HStack(spacing: 42) {
                    Button { audio.skip(seconds: -15) } label: {
                        Image(systemName: "gobackward.15").font(.system(size: 27))
                    }
                    Button { audio.togglePlayback() } label: {
                        Image(systemName: audio.isPlaying ? "pause.fill" : "play.fill")
                            .font(.system(size: 30, weight: .bold))
                            .foregroundStyle(background)
                            .frame(width: 76, height: 76)
                            .background(accent, in: Circle())
                            .shadow(color: accent.opacity(0.35), radius: 18)
                    }
                    Button { audio.skip(seconds: 15) } label: {
                        Image(systemName: "goforward.15").font(.system(size: 27))
                    }
                }
                .buttonStyle(.plain)
                .foregroundStyle(.white)

                Button {
                    showingImporter = true
                } label: {
                    Label("Import music", systemImage: "plus")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 17)
                        .background(.white.opacity(0.10), in: RoundedRectangle(cornerRadius: 18))
                        .overlay {
                            RoundedRectangle(cornerRadius: 18)
                                .stroke(.white.opacity(0.15), lineWidth: 1)
                        }
                }

                Spacer(minLength: 8)
            }
            .padding(.horizontal, 26)
            .padding(.top, 18)
            .padding(.bottom, 12)
        }
        .fileImporter(isPresented: $showingImporter,
                      allowedContentTypes: [.audio, .mp3, .mpeg4Audio],
                      allowsMultipleSelection: false) { result in
            if case .success(let urls) = result, let url = urls.first {
                audio.load(url: url)
            }
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("NOVA")
                    .font(.system(size: 13, weight: .heavy, design: .rounded))
                    .tracking(5)
                    .foregroundStyle(accent)
                Text("MUSIC")
                    .font(.system(size: 27, weight: .black, design: .rounded))
                    .tracking(2)
                    .foregroundStyle(.white)
            }
            Spacer()
            Image(systemName: "ellipsis")
                .font(.title2.bold())
                .foregroundStyle(.white.opacity(0.8))
                .padding(13)
                .background(.white.opacity(0.08), in: Circle())
        }
    }
}

#Preview {
    ContentView()
}
