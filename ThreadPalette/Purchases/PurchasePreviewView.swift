import SwiftUI
import UIKit

struct PurchasePreviewView: View {
    let purchase: PurchaseModel
    @EnvironmentObject var userService: UserService

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 10) {
                Text(purchase.shopName.isEmpty ? "Unnamed Shop" : purchase.shopName)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color("textMain"))
                Text(purchase.date, style: .date)
                    .font(.system(size: 14))
                    .foregroundStyle(Color("textSecondary"))
                Text(String(format: "$%.2f", purchase.totalPrice))
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(Color("accentMain"))
                Text("\(purchase.threadIds.count) items")
                    .font(.system(size: 12))
                    .foregroundStyle(Color("textSecondary"))
            }
            Spacer()
            if let receiptImage = purchase.receiptImageData, let uiImage = UIImage(data: receiptImage) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 60, height: 60)
                    .clipped()
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .lightFramed(isBordered: true)
    }
}

