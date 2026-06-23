//  DetailRowView.swift — Reusable icon + label + value row for the detail screen
import SwiftUI

struct DetailRowView: View {
    let icon: String
    let color: Color
    let title: String
    let value: String

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            // Coloured icon badge
            ZStack {
                Circle().fill(color.opacity(0.15)).frame(width: 36, height: 36)
                Image(systemName: icon)
                    .font(.system(size: 15, weight: .semibold)).foregroundColor(color)
            }
            // Label and value
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption).fontWeight(.bold).foregroundColor(.secondary)
                    .textCase(.uppercase).tracking(0.5)
                Text(value)
                    .font(.body).foregroundColor(.primary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer()
        }
        .padding(.vertical, 6)
    }
}
