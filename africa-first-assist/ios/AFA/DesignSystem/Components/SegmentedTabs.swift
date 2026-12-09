import SwiftUI

/// Onglets segmentés accessibles : libellés jamais coupés, défilement horizontal aux grandes tailles.
struct SegmentedTabs<Option: Hashable & Identifiable & CaseIterable>: View where Option.AllCases: RandomAccessCollection, Option: SegmentTitled {
    @Binding var selection: Option
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        Group {
            if typeSize.isAccessibilitySize {
                ScrollView(.horizontal, showsIndicators: false) { row }
            } else {
                row
            }
        }
        .accessibilityElement(children: .contain)
    }

    private var row: some View {
        HStack(spacing: 4) {
            ForEach(Option.allCases) { option in
                let isSelected = option == selection
                Button {
                    withAnimation(.easeOut(duration: 0.2)) { selection = option }
                } label: {
                    Text(option.segmentTitle)
                        .afaFont(.status)
                        .lineLimit(1)
                        .fixedSize()
                        .foregroundStyle(isSelected ? Color.white : AFAColor.textPrimary)
                        .padding(.horizontal, 14)
                        .frame(maxWidth: typeSize.isAccessibilitySize ? nil : .infinity, minHeight: 44)
                        .background(isSelected ? AFAColor.brand : Color.clear, in: Capsule())
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .frame(minHeight: 48)
                .accessibilityAddTraits(isSelected ? .isSelected : [])
            }
        }
        .padding(2)
        .background(AFAColor.surface, in: Capsule())
        .overlay(Capsule().strokeBorder(AFAColor.divider, lineWidth: 1))
    }
}

protocol SegmentTitled {
    var segmentTitle: LocalizedStringKey { get }
}

#Preview("Onglets segmentés") {
    struct Demo: View {
        @State var section: ContractDetailView.Section = .overview
        var body: some View {
            VStack(spacing: 24) {
                SegmentedTabs(selection: $section)
                SegmentedTabs(selection: $section).dynamicTypeSize(.accessibility3)
            }
            .padding(20)
            .background(AFAColor.background)
        }
    }
    return Demo()
}
