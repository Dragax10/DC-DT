import SwiftUI

/// Profil : langue (français / arabe), notifications par type (les critiques ne se coupent pas),
/// thème clair / sombre / système.
struct ProfileView: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        @Bindable var model = model
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 16) {
                    ZStack {
                        Circle().fill(AFAColor.surfaceMuted)
                        AFAIconView(icon: .person, size: 32).foregroundStyle(AFAColor.textPrimary)
                    }
                    .frame(width: 64, height: 64)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(verbatim: model.user.fullName)
                            .afaFont(.cardTitle)
                            .foregroundStyle(AFAColor.textPrimary)
                        Text(verbatim: model.user.phone.display)
                            .afaFont(.secondary)
                            .foregroundStyle(AFAColor.textSecondary)
                            .environment(\.layoutDirection, .leftToRight)
                    }
                }
                .afaCard()
                .padding(.bottom, AFASpacing.betweenSections)

                SectionHeader(title: "Langue").padding(.bottom, 8)
                choiceCard(AppLanguage.allCases, selection: $model.language) { lang in
                    Text(verbatim: lang.nativeName)
                }
                .padding(.bottom, AFASpacing.betweenSections)

                SectionHeader(title: "Apparence").padding(.bottom, 8)
                choiceCard(ThemePreference.allCases, selection: $model.theme) { theme in
                    Text(LocalizedStringKey(theme.title))
                }
                .padding(.bottom, AFASpacing.betweenSections)

                SectionHeader(title: "Notifications").padding(.bottom, 8)
                VStack(spacing: 0) {
                    ForEach(Array(NotificationKind.allCases.enumerated()), id: \.element) { index, kind in
                        if index > 0 { AFADivider().padding(.horizontal, 20) }
                        notificationRow(kind)
                    }
                }
                .afaCard(padding: 0)
            }
            .padding(AFASpacing.screen)
            .padding(.bottom, AFATabBar.reservedHeight)
        }
        .afaPushedScreen("Mon profil")
    }

    private func choiceCard<Option: Hashable & Identifiable>(_ options: [Option], selection: Binding<Option>,
                                                             label: @escaping (Option) -> Text) -> some View {
        VStack(spacing: 0) {
            ForEach(Array(options.enumerated()), id: \.element.id) { index, option in
                if index > 0 { AFADivider().padding(.horizontal, 20) }
                Button {
                    selection.wrappedValue = option
                } label: {
                    HStack {
                        label(option)
                            .afaFont(.actionRow)
                            .foregroundStyle(AFAColor.textPrimary)
                        Spacer()
                        if selection.wrappedValue == option {
                            AFAIconView(icon: .check).foregroundStyle(AFAColor.accent)
                        }
                    }
                    .padding(.horizontal, 20)
                    .frame(minHeight: 56)
                    .contentShape(Rectangle())
                }
                .buttonStyle(RowPressStyle())
                .accessibilityAddTraits(selection.wrappedValue == option ? .isSelected : [])
            }
        }
        .afaCard(padding: 0)
    }

    private func notificationRow(_ kind: NotificationKind) -> some View {
        let binding = Binding<Bool>(
            get: { kind.isCritical || (model.notificationPreferences[kind] ?? true) },
            set: { model.notificationPreferences[kind] = $0 }
        )
        return Toggle(isOn: binding) {
            VStack(alignment: .leading, spacing: 2) {
                Text(LocalizedStringKey(kind.title))
                    .afaFont(.actionRow)
                    .foregroundStyle(AFAColor.textPrimary)
                Text(LocalizedStringKey(kind.detail))
                    .afaFont(.secondary)
                    .foregroundStyle(AFAColor.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                if kind.isCritical {
                    Text("Toujours activées : elles vous préviennent quand l'aide arrive.")
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .tint(AFAColor.brand)
        .disabled(kind.isCritical)
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
    }
}

#Preview("Profil") {
    NavigationStack { ProfileView() }
        .environment(AppModel())
}
