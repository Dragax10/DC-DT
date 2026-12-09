import SwiftUI
import PhotosUI
import UniformTypeIdentifiers

/// Envoi d'une pièce : choix (photo ou PDF), envoi en cours, succès, échec (fichier gardé, Réessayer, Appeler).
/// Le fichier choisi n'est envoyé nulle part : le service est simulé.
struct DocumentUploadView: View {
    let claim: ClaimFile
    var onClose: () -> Void
    @Environment(AppModel.self) private var model
    @State private var photo: PhotosPickerItem?
    @State private var showsFileImporter = false
    @State private var fileName: String?
    @State private var state: UploadState = .choosing

    enum UploadState: Equatable { case choosing, uploading, sent, failed }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    switch state {
                    case .choosing: choosing
                    case .uploading: uploading
                    case .sent: sent
                    case .failed: failed
                    }
                }
                .padding(AFASpacing.screen)
            }
            .background(AFAColor.background.ignoresSafeArea())
            .navigationTitle(Text("Envoyer la pièce"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(action: onClose) {
                        AFAIconView(icon: .close).foregroundStyle(AFAColor.textPrimary)
                            .frame(width: 48, height: 48)
                    }
                    .accessibilityLabel(Text("Fermer"))
                }
            }
        }
        .onChange(of: photo) { _, item in
            guard item != nil else { return }
            fileName = "Photo"
            Task { await upload() }
        }
        .fileImporter(isPresented: $showsFileImporter, allowedContentTypes: [.pdf]) { result in
            if case .success(let url) = result {
                fileName = url.lastPathComponent
                Task { await upload() }
            }
        }
    }

    private var choosing: some View {
        VStack(alignment: .leading, spacing: 16) {
            if let doc = claim.requestedDocument {
                Text(LocalizedStringKey(doc.what))
                    .afaFont(.screenTitle)
                    .foregroundStyle(AFAColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                Text(LocalizedStringKey(doc.how))
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            PhotosPicker(selection: $photo, matching: .images) {
                AFAButtonLabel("Choisir une photo", icon: .photoCamera)
            }
            .buttonStyle(.afaPrimary)
            Button { showsFileImporter = true } label: {
                AFAButtonLabel("Choisir un PDF", icon: .pictureAsPdf)
            }
            .buttonStyle(.afaSecondary)
            Text("Une photo nette, à plat, avec tout le document visible.")
                .afaFont(.secondary)
                .foregroundStyle(AFAColor.textSecondary)
        }
    }

    private var uploading: some View {
        VStack(spacing: 16) {
            ProgressView()
                .controlSize(.large)
                .padding(.top, 40)
            Text("Envoi en cours…")
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
            if let fileName {
                Text(verbatim: fileName)
                    .afaFont(.secondary)
                    .foregroundStyle(AFAColor.textSecondary)
            }
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
    }

    private var sent: some View {
        VStack(alignment: .leading, spacing: 16) {
            ZStack {
                Circle().fill(AFAColor.surfaceMuted)
                AFAIconView(icon: .checkCircle, size: 32).foregroundStyle(AFAColor.statusActive)
            }
            .frame(width: 72, height: 72)
            Text("Pièce envoyée")
                .afaFont(.screenTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .accessibilityAddTraits(.isHeader)
            Text("Votre chargée la vérifie. Vous recevrez une notification à la prochaine étape.")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            Button("Retour au dossier", action: onClose)
                .buttonStyle(.afaPrimary)
        }
    }

    private var failed: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("L'envoi n'a pas abouti")
                .afaFont(.screenTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .accessibilityAddTraits(.isHeader)
            Text("Votre fichier est gardé. Réessayez, ou appelez l'assistance si le problème continue.")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            Button("Réessayer") { Task { await upload() } }
                .buttonStyle(.afaPrimary)
            CallAssistanceButton(kind: .secondary)
            Button("Choisir un autre fichier") { state = .choosing; photo = nil }
                .buttonStyle(.afaLink)
        }
    }

    private func upload() async {
        state = .uploading
        do {
            try await model.services.claims.uploadDocument(for: claim.reference, fileName: fileName ?? "")
            model.markDocumentSent(for: claim.reference)
            state = .sent
        } catch {
            state = .failed
        }
    }
}

#Preview("Envoyer une pièce") {
    DocumentUploadView(claim: DemoData.claimInProgress, onClose: {})
        .environment(AppModel())
}
