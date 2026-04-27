import SwiftUI

struct DeedRowView: View {
    let deed: DeedCard
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 10) {
                Text(deed.emoji.isEmpty ? "•" : deed.emoji)
                    .font(.system(size: 28))

                VStack(alignment: .leading, spacing: 2) {
                    Text(deed.name)
                        .font(.body.weight(.semibold))
                        .foregroundStyle(textColor)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                }

                Spacer(minLength: 0)
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(cardColor)
            )
        }
        .buttonStyle(.plain)
    }

    private var cardColor: Color {
        Color(hex: deed.colorHex, fallback: .accentColor)
    }

    private var textColor: Color {
        Color(hex: deed.textColorHex, fallback: .white)
    }
}
