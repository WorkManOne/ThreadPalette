import SwiftUI

struct PurchasesView: View {
    @EnvironmentObject var userService: UserService

    var body: some View {
        ZStack {
            ScrollView {
                LazyVStack(spacing: 15) {
                    ForEach(userService.purchases.sorted(by: { $0.date > $1.date })) { purchase in
                        NavigationLink {
                            EditPurchaseView(purchase: purchase)
                        } label: {
                            PurchasePreviewView(purchase: purchase)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, getSafeAreaTop() + 100)
                .padding(.bottom, getSafeAreaBottom() + 100)
            }
            NavigationLink {
                EditPurchaseView()
            } label: {
                Text("+ Add Purchase")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color("whiteMain"))
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 30)
                            .fill(Color("accentMain"))
                    )
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
            .padding(.bottom, getSafeAreaBottom() + 20)
        }
        .customHeader(title: "Purchase History", isDismiss: true)
    }
}

