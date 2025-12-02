import SwiftUI
import UIKit

struct ColorCombinationPreviewView: View {
    let combination: ColorCombinationModel
    @EnvironmentObject var userService: UserService

    var body: some View {
        HStack(alignment: .top) {
            ZStack {
                if let imageData = combination.imageData, let uiImage = UIImage(data: imageData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 60, height: 60)
                        .clipped()
                } else {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 15, maximum: 20)), GridItem(.adaptive(minimum: 15, maximum: 20))]) {
                        ForEach(Array(combination.colorIds), id: \.self) { colorId in
                            if let thread = userService.threads.first(where: { $0.id == colorId }) {
                                Circle()
                                    .fill(thread.color.color)
                                    .frame(width: 15, height: 15)
                            }
                        }
                    }
                    .padding()
                    .frame(width: 60)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color("backgroundSecondary"))
                    )
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 10))
            VStack(alignment: .leading, spacing: 10) {
                Text(combination.name.isEmpty ? "Unnamed Combination" : combination.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color("textMain"))
                    .multilineTextAlignment(.leading)
                Text(combination.category.rawValue)
                    .font(.system(size: 12))
                    .foregroundStyle(Color("textMain"))
                    .padding(5)
                    .background(
                        RoundedRectangle(cornerRadius: 5)
                            .fill(Color("backgroundSecondary"))
                    )
                HStack {
                    ForEach(0..<5) { index in
                        Image(systemName: index < combination.rating ? "star.fill" : "star")
                            .font(.system(size: 12))
                            .foregroundStyle(Color.accentMain)
                    }
                }
                if !combination.description.isEmpty {
                    Text(combination.description)
                        .font(.system(size: 14))
                        .foregroundStyle(Color("textSecondary"))
                        .lineLimit(2)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .lightFramed(isBordered: true)
    }
}

