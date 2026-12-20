import SwiftUI

struct ContentView: View {
    private let appURL = URL(string: "https://freecode.sh/app")!

    @State private var isLoading = true
    @State private var loadProgress: Double = 0.0
    @State private var errorMessage: String?
    @State private var reloadTrigger = UUID()

    var body: some View {
        ZStack(alignment: .top) {
            Color("LaunchBackground")
                .ignoresSafeArea()

            WebView(
                url: appURL,
                isLoading: $isLoading,
                loadProgress: $loadProgress,
                errorMessage: $errorMessage,
                reloadTrigger: reloadTrigger
            )
            .ignoresSafeArea(.container, edges: .bottom)

            if isLoading && loadProgress < 1.0 && errorMessage == nil {
                GeometryReader { proxy in
                    Rectangle()
                        .fill(Color.accentColor)
                        .frame(width: max(0, proxy.size.width * loadProgress), height: 2.5)
                        .animation(.easeOut(duration: 0.2), value: loadProgress)
                }
                .frame(height: 2.5)
                .allowsHitTesting(false)
            }

            if let errorMessage {
                VStack(spacing: 16) {
                    Spacer()

                    Image(systemName: "wifi.slash")
                        .font(.system(size: 40, weight: .light))
                        .foregroundStyle(.secondary)

                    Text("Couldn't Load Freecode")
                        .font(.title3.weight(.semibold))

                    Text(errorMessage)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)

                    Button {
                        self.errorMessage = nil
                        self.reloadTrigger = UUID()
                    } label: {
                        Label("Try Again", systemImage: "arrow.clockwise")
                            .font(.body.weight(.medium))
                            .padding(.horizontal, 20)
                            .padding(.vertical, 10)
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.top, 4)

                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color("LaunchBackground"))
            }
        }
    }
}

#Preview {
    ContentView()
}
