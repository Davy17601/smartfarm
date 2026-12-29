//
//  OnboardingView.swift
//  SmartFarm
//

import SwiftUI

struct OnboardingView: View {
    @Binding var showOnboarding: Bool

    var body: some View {
        ZStack {
            // Background image
            Image("onboarding_background")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()
                    .frame(height: 80)

                // Logo - rice emoji matching Dashboard greeting
                Text("🌾")
                    .font(.system(size: 80))
                    .padding(.bottom, 24)

                // App Title - Welcome message in Khmer with "Farm" highlighted
                (Text(L("onboarding.titlePrefix"))
                    .foregroundColor(.black)
                 + Text("Farm")
                    .foregroundColor(Color(red: 0.1, green: 0.6, blue: 0.2))
                 + Text(L("onboarding.titleSuffix"))
                    .foregroundColor(.black))
                    .font(.custom("KhmerOSMuolLight", size: 32))
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 16)

                // Subtitle in Khmer
                Text(L("onboarding.tagline"))
                    .font(.system(size: 22, weight: .medium))
                    .foregroundColor(.black)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
                    .padding(.bottom, 24)

                // Description text
                Text(L("onboarding.description"))
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.black.opacity(0.75))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)

                Spacer()

                // Start button - pill-shaped with glassmorphism effect
                Button(action: {
                    showOnboarding = false
                }) {
                    Text(L("onboarding.start"))
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 70)
                        .padding(.vertical, 16)
                        .background(
                            ZStack {
                                Capsule()
                                    .fill(Color(red: 0.1, green: 0.5, blue: 0.2))
                                Capsule()
                                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                Capsule()
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color.white.opacity(0.15),
                                                Color.white.opacity(0.05)
                                            ]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                            }
                        )
                        .shadow(color: Color.black.opacity(0.2), radius: 8, x: 0, y: 4)
                }
                .padding(.bottom, 50)
            }
        }
    }
}

struct OnboardingView_Previews: PreviewProvider {
    static var previews: some View {
        OnboardingView(showOnboarding: .constant(true))
    }
}
