import SwiftUI

/// The landing page: a premium local feature hub with quick access to every tool.
struct FeatureHubView: View {
    @Environment(\.appLanguage) private var language
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @EnvironmentObject private var taskCenter: MigrationTaskCenter
    @State private var entranceShown = false
    let onSelectTab: (AppSection) -> Void
    let onOpenSettings: () -> Void
    let onOpenLogs: () -> Void

    var body: some View {
        NavigationStack {
            ZStack {
                PremiumHomeBackground()
                    .ignoresSafeArea()

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 22) {
                        hero
                        statusCard
                        section(
                            title: language.text("home.section.device"),
                            eyebrow: "DEVICE",
                            icon: "iphone.gen3"
                        ) {
                            NavigationLink { GestaltCardsView() } label: {
                                premiumCard("home.card.gestalt", detail: "home.card.gestalt_detail", icon: "cpu.fill", tint: .orange)
                            }
                            NavigationLink { KeypadThemeView() } label: {
                                premiumCard("home.card.keypad", detail: "home.card.keypad_detail", icon: "circle.grid.3x3.fill", tint: .purple)
                            }
                            NavigationLink { SupervisedModeView() } label: {
                                premiumCard("home.card.supervised", detail: "home.card.supervised_detail", icon: "checkmark.shield", tint: .green)
                            }
                            NavigationLink { SystemSettingsView() } label: {
                                premiumCard("home.card.systemsettings", detail: "home.card.systemsettings_detail", icon: "text.bubble", tint: .blue)
                            }
                            NavigationLink { LaunchArtworkView() } label: {
                                premiumCard("home.card.launchartwork", detail: "home.card.launchartwork_detail", icon: "photo.on.rectangle.angled", tint: .pink)
                            }
                            NavigationLink {
                                WallpaperLabView(onOpenSettings: onOpenSettings, onOpenLogs: onOpenLogs)
                            } label: {
                                premiumCard("home.card.wallpapers", detail: "home.card.wallpapers_detail", icon: "sparkles.tv", tint: .cyan)
                            }
                        }

                        section(
                            title: language.text("home.section.apps"),
                            eyebrow: "APPS & PATCHES",
                            icon: "square.stack.3d.up.fill"
                        ) {
                            NavigationLink {
                                PatchProjectsView(onOpenSettings: onOpenSettings, onOpenLogs: onOpenLogs)
                            } label: {
                                premiumCard("home.card.patches", detail: "home.card.patches_detail", icon: "square.stack.3d.up.fill", tint: .orange)
                            }
                            NavigationLink {
                                RepositoryNewView(onOpenSettings: onOpenSettings, onOpenLogs: onOpenLogs)
                            } label: {
                                premiumCard("home.card.market", detail: "home.card.market_detail", icon: "sparkles", tint: .yellow)
                            }
                            NavigationLink {
                                RepositorySourcesView(onOpenSettings: onOpenSettings, onOpenLogs: onOpenLogs)
                            } label: {
                                premiumCard("home.card.sources", detail: "home.card.sources_detail", icon: "shippingbox.fill", tint: .blue)
                            }
                        }

                        section(
                            title: language.text("home.section.data"),
                            eyebrow: "DATA & TOOLS",
                            icon: "folder.fill"
                        ) {
                            Button { onSelectTab(.files) } label: {
                                premiumCard("home.card.files", detail: "home.card.files_detail", icon: "folder.fill", tint: .blue)
                            }.buttonStyle(.plain)
                            Button { onSelectTab(.search) } label: {
                                premiumCard("home.card.search", detail: "home.card.search_detail", icon: "magnifyingglass", tint: .indigo)
                            }.buttonStyle(.plain)
                            Button { onSelectTab(.cleaner) } label: {
                                premiumCard("home.card.cleaner", detail: "home.card.cleaner_detail", icon: "sparkles", tint: .mint)
                            }.buttonStyle(.plain)
                            NavigationLink { NotificationSoundView() } label: {
                                premiumCard("home.card.sounds", detail: "home.card.sounds_detail", icon: "speaker.wave.2.fill", tint: .pink)
                            }
                            NavigationLink { BackupCenterView() } label: {
                                premiumCard("home.card.backups", detail: "home.card.backups_detail", icon: "externaldrive.fill", tint: .teal)
                            }
                            NavigationLink { WiFiShareView() } label: {
                                premiumCard("home.card.wifishare", detail: "home.card.wifishare_detail", icon: "wifi", tint: .green)
                            }
                            NavigationLink { AdCacheBlockerView() } label: {
                                premiumCard("home.card.adlock", detail: "home.card.adlock_detail", icon: "megaphone.fill", tint: .orange)
                            }
                            NavigationLink { AppSaveBackupView() } label: {
                                premiumCard("home.card.savebackups", detail: "home.card.savebackups_detail", icon: "arrow.down.doc.fill", tint: .cyan)
                            }
                            NavigationLink { FileReplaceView() } label: {
                                premiumCard("home.card.filereplace", detail: "home.card.filereplace_detail", icon: "arrowshape.replace.forward.fill", tint: .purple)
                            }
                            NavigationLink { MigrationView() } label: {
                                premiumCard("home.card.migration", detail: "home.card.migration_detail", icon: "arrow.left.arrow.right.square.fill", tint: .yellow)
                            }.badge(taskCenter.pendingResumes.count)
                        }

                        section(
                            title: language.text("home.section.about"),
                            eyebrow: "SYSTEM",
                            icon: "gearshape.fill"
                        ) {
                            NavigationLink { LogView() } label: {
                                premiumCard("home.card.logs", detail: "home.card.logs_detail", icon: "apple.terminal.fill", tint: .green)
                            }
                            NavigationLink { AcknowledgementsView() } label: {
                                premiumCard("home.card.ack", detail: "home.card.ack_detail", icon: "heart.text.square.fill", tint: .pink)
                            }
                            RespringButton()
                            Button(action: onOpenSettings) {
                                premiumCard("home.card.settings", detail: "home.card.settings_detail", icon: "gear", tint: .gray)
                            }.buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 14)
                    .padding(.bottom, 32)
                    .opacity(entranceShown ? 1 : 0)
                    .offset(y: entranceShown ? 0 : 12)
                }
            }
            .navigationTitle(language.text("tab.features"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                AppUtilityToolbar(language: language, onOpenSettings: onOpenSettings, onOpenLogs: onOpenLogs)
            }
            .onAppear {
                taskCenter.refreshPendingResumes()
                guard !entranceShown, !reduceMotion else { entranceShown = true; return }
                withAnimation(.easeOut(duration: 0.34)) { entranceShown = true }
            }
        }
        .tint(AppTheme.accent)
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("ATH EXTERNAL")
                        .font(.system(size: 12, weight: .black, design: .rounded))
                        .tracking(2.0)
                        .foregroundStyle(.white.opacity(0.58))
                    Text("Your device.\nYour control.")
                        .font(.system(size: 31, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer()
                AppLogo(size: 58)
                    .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).stroke(Color.white.opacity(0.34), lineWidth: 1))
                    .shadow(color: AppTheme.neon.opacity(0.32), radius: 18, y: 8)
            }
            Text("A focused control center for patches, backups, customization and safe device tools.")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.white.opacity(0.64))
                .fixedSize(horizontal: false, vertical: true)
            HStack(spacing: 8) {
                PremiumPill(icon: "checkmark.shield.fill", text: "SECURE", tint: .green)
                PremiumPill(icon: "bolt.fill", text: "READY", tint: .orange)
                PremiumPill(icon: "sparkles", text: appVersion, tint: .purple)
            }
        }
        .padding(20)
        .background(
            LinearGradient(
                colors: [AppTheme.sky.opacity(0.36), AppTheme.neon.opacity(0.10), AppTheme.pirateRed.opacity(0.14)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ), in: RoundedRectangle(cornerRadius: 28, style: .continuous)
        )
        .overlay(RoundedRectangle(cornerRadius: 28, style: .continuous).stroke(Color.white.opacity(0.16), lineWidth: 1))
        .shadow(color: .black.opacity(0.24), radius: 22, y: 10)
    }

    private var statusCard: some View {
        HStack(spacing: 13) {
            ZStack {
                Circle().fill((SandboxAccess.needsWorseQuery && SandboxAccess.appGroup == nil ? Color.orange : Color.green).opacity(0.16))
                Image(systemName: SandboxAccess.needsWorseQuery && SandboxAccess.appGroup == nil ? "exclamationmark.triangle.fill" : "checkmark.shield.fill")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(SandboxAccess.needsWorseQuery && SandboxAccess.appGroup == nil ? .orange : .green)
            }
            .frame(width: 42, height: 42)
            VStack(alignment: .leading, spacing: 4) {
                Text(language.text("home.status"))
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.secondary)
                Text(SandboxAccess.needsWorseQuery && SandboxAccess.appGroup == nil ? language.text("home.app_group_missing") : "System ready")
                    .font(.headline.weight(.semibold))
                Text("iOS \(AppInfo.osVersion)  •  \(SandboxAccess.backend.displayName)")
                    .font(.caption.monospaced())
                    .foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
        }
        .padding(15)
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(Color.white.opacity(0.13), lineWidth: 1))
    }

    @ViewBuilder
    private func section<Content: View>(title: String, eyebrow: String, icon: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                Label(title, systemImage: icon)
                    .font(.title3.weight(.bold))
                Spacer()
                Text(eyebrow)
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .tracking(1.1)
                    .foregroundStyle(.secondary)
            }
            VStack(spacing: 9) { content() }
        }
    }

    private func premiumCard(_ titleKey: String, detail: String, icon: String, tint: Color) -> some View {
        HStack(spacing: 13) {
            ZStack {
                RoundedRectangle(cornerRadius: 13, style: .continuous)
                    .fill(tint.opacity(0.14))
                Image(systemName: icon)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(tint)
            }
            .frame(width: 42, height: 42)
            VStack(alignment: .leading, spacing: 3) {
                Text(language.text(titleKey))
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
                Text(language.text(detail))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
            Spacer(minLength: 6)
            Image(systemName: "chevron.right")
                .font(.caption.weight(.bold))
                .foregroundStyle(.tertiary)
        }
        .padding(13)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).stroke(Color.white.opacity(0.11), lineWidth: 1))
        .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    private var appVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "—"
    }
}

private struct PremiumPill: View {
    let icon: String
    let text: String
    let tint: Color

    var body: some View {
        Label(text, systemImage: icon)
            .font(.system(size: 9, weight: .bold, design: .rounded))
            .foregroundStyle(tint)
            .padding(.horizontal, 9)
            .padding(.vertical, 6)
            .background(tint.opacity(0.12), in: Capsule())
            .overlay(Capsule().stroke(tint.opacity(0.22), lineWidth: 0.8))
    }
}

private struct PremiumHomeBackground: View {
    var body: some View {
        GeometryReader { proxy in
            ZStack {
                Color(uiColor: .systemBackground)
                RadialGradient(colors: [AppTheme.sky.opacity(0.22), .clear], center: .topLeading, startRadius: 0, endRadius: proxy.size.width * 0.86)
                RadialGradient(colors: [AppTheme.neon.opacity(0.10), .clear], center: .bottomTrailing, startRadius: 0, endRadius: proxy.size.width * 0.92)
                LinearGradient(colors: [.clear, AppTheme.ocean.opacity(0.34)], startPoint: .top, endPoint: .bottom)
            }
        }
    }
}
