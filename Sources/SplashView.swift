import SwiftUI

struct SplashView: View {
    var body: some View {
        ZStack {
            AppConfig.darkBackground
                .ignoresSafeArea()

            RadialGradient(
                gradient: Gradient(colors: [
                    AppConfig.accentRed.opacity(0.18),
                    Color.clear
                ]),
                center: .center,
                startRadius: 10,
                endRadius: 240
            )
            .ignoresSafeArea()

            VStack(spacing: 22) {
                Image("LaunchLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 112, height: 112)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
                    .shadow(color: AppConfig.accentRed.opacity(0.28), radius: 24, x: 0, y: 10)

                VStack(spacing: 6) {
                    Text("SINH STORE")
                        .font(.system(size: 22, weight: .heavy, design: .rounded))
                        .tracking(2.0)
                        .foregroundColor(.white)

                    Text(AppConfig.subtitle)
                        .font(.system(size: 12, weight: .semibold))
                        .tracking(1.2)
                        .foregroundColor(Color.white.opacity(0.55))
                }

                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: AppConfig.accentRed))
                    .scaleEffect(1.05)
                    .padding(.top, 8)
            }
        }
    }
}
