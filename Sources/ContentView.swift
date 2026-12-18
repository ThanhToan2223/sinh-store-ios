import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = WebViewModel()

    private var activeBackground: Color {
        viewModel.isDarkTheme ? AppConfig.darkBackground : AppConfig.lightBackground
    }

    var body: some View {
        ZStack {
            activeBackground
                .ignoresSafeArea()

            WebViewContainer(viewModel: viewModel)
                .ignoresSafeArea(edges: .bottom)

            if viewModel.hasFinishedInitialLoad && viewModel.isLoading && viewModel.estimatedProgress < 1.0 {
                VStack(spacing: 0) {
                    GeometryReader { geo in
                        LinearGradient(
                            colors: [AppConfig.accentRed, AppConfig.accentOrange],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .frame(width: geo.size.width * CGFloat(max(0.05, viewModel.estimatedProgress)), height: 2.5)
                        .animation(.easeOut(duration: 0.2), value: viewModel.estimatedProgress)
                    }
                    .frame(height: 2.5)
                    Spacer()
                }
            }

            if let errorMessage = viewModel.errorMessage {
                offlineOverlay(message: errorMessage)
                    .transition(.opacity)
            }

            if !viewModel.hasFinishedInitialLoad && viewModel.errorMessage == nil {
                SplashView()
                    .transition(.opacity)
            }
        }
        .animation(.easeOut(duration: 0.28), value: viewModel.hasFinishedInitialLoad)
        .animation(.easeOut(duration: 0.2), value: viewModel.errorMessage)
        .preferredColorScheme(viewModel.isDarkTheme ? .dark : .light)
    }

    private func offlineOverlay(message: String) -> some View {
        ZStack {
            AppConfig.darkBackground
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Image("LaunchLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 84, height: 84)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    .opacity(0.95)

                VStack(spacing: 8) {
                    Text("Mất kết nối máy chủ")
                        .font(.system(size: 19, weight: .bold))
                        .foregroundColor(.white)

                    Text(message)
                        .font(.system(size: 14))
                        .foregroundColor(Color.white.opacity(0.68))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }

                Button {
                    viewModel.reload()
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "arrow.clockwise")
                            .font(.system(size: 15, weight: .bold))
                        Text("Thử lại")
                            .font(.system(size: 15, weight: .bold))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 13)
                    .background(
                        LinearGradient(
                            colors: [AppConfig.accentRed, AppConfig.accentOrange],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .clipShape(Capsule())
                    .shadow(color: AppConfig.accentRed.opacity(0.35), radius: 12, x: 0, y: 6)
                }
                .padding(.top, 6)
            }
        }
    }
}
