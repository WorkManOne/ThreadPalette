import SwiftUI
import UIKit

struct ThreadPreviewView: View {
    let thread: ThreadModel

    var body: some View {
        HStack(alignment: .top) {
            ZStack {
                if let imageData = thread.imageData, let uiImage = UIImage(data: imageData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 60, height: 60)
                        .clipped()
                } else {
                    Rectangle()
                        .fill(thread.color.color.opacity(0.3))
                        .frame(width: 60, height: 60)
                        .overlay(
                            Image(systemName: "circle.fill")
                                .foregroundStyle(thread.color.color)
                        )
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 10))
            VStack(alignment: .leading, spacing: 10) {
                Text(thread.name.isEmpty ? "Unnamed Thread" : thread.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color("textMain"))
                    .multilineTextAlignment(.leading)
                HStack {
                    Circle()
                        .fill(thread.color.color)
                        .frame(width: 12, height: 12)
                    Text(thread.color.rawValue)
                        .font(.system(size: 14))
                        .foregroundStyle(Color("primaryMain"))
                    Text("•")
                        .font(.system(size: 14))
                        .foregroundStyle(Color("textSecondary"))
                    Text("\(Int(thread.meterage))m")
                        .font(.system(size: 14))
                        .foregroundStyle(Color("textSecondary"))
                }
                HStack {
                    Text(thread.material.rawValue)
                        .font(.system(size: 12))
                        .foregroundStyle(Color("textMain"))
                        .padding(5)
                        .background(
                            RoundedRectangle(cornerRadius: 5)
                                .fill(Color("backgroundSecondary"))
                        )
                    if !thread.brand.isEmpty {
                        Text("•")
                            .font(.system(size: 12))
                            .foregroundStyle(Color("textSecondary"))
                        Text(thread.brand)
                            .font(.system(size: 12))
                            .foregroundStyle(Color("textSecondary"))
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .lightFramed(isBordered: true)
    }
}

