import SwiftUI

struct ExternalMaintenanceView: View {
    let message: String

    var body: some View {
        ZStack {
            AppTheme.ocean
                .ignoresSafeArea()
            RadialGradient(
                colors: [AppTheme.pirateRed.opacity(0.22), .clear],
                center: .topTrailing,
                startRadius: 10,
                endRadius: 460
            )
            RadialGradient(
                colors: [AppTheme.neon.opacity(0.12), .clear],
                center: .bottomLeading,
                startRadius: 10,
                endRadius: 420
            )

            VStack(spacing: 22) {
                AppLogo(size: 92)
                    .overlay {
                        RoundedRectangle(cornerRadius: 22, style: .continuous)
                            .stroke(AppTheme.neon.opacity(0.72), lineWidth: 1)
                    }
                    .shadow(color: AppTheme.neon.opacity(0.28), radius: 20)

                Text("ATH EXTERNAL")
                    .font(.system(size: 27, weight: .black, design: .rounded))
                    .tracking(2.0)
                    .foregroundStyle(.white)

                VStack(spacing: 10) {
                    Image(systemName: "wrench.and.screwdriver.fill")
                        .font(.system(size: 27, weight: .bold))
                        .foregroundStyle(AppTheme.neon)
                    Text("MAINTENANCE")
                        .font(.system(size: 13, weight: .bold, design: .monospaced))
                        .tracking(2.0)
                        .foregroundStyle(AppTheme.neon)
                    Text(message.isEmpty ? "ATH EXTERNAL is temporarily under maintenance. Please try again later." : message)
                        .font(.body.weight(.medium))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white.opacity(0.72))
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(24)
                .frame(maxWidth: 420)
                .background(Color.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
                .overlay {
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .stroke(AppTheme.neon.opacity(0.28), lineWidth: 1)
                }

                Text("Please try again later.")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.45))
            }
            .padding(24)
            .frame(maxWidth: 500)
        }
        .preferredColorScheme(.dark)
        .accessibilityElement(children: .contain)
        .accessibilityLabel("ATH EXTERNAL maintenance")
    }
}
