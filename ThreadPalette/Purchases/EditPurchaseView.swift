import SwiftUI
import UIKit

struct EditPurchaseView: View {
    let isEditing: Bool
    @State private var purchase: PurchaseModel
    @EnvironmentObject var userService: UserService
    @Environment(\.dismiss) var dismiss

    @State private var showImagePicker = false
    @State private var pickerSource: UIImagePickerController.SourceType = .photoLibrary
    @State private var showSourceSheet = false
    @State private var quantities: [UUID: Double] = [:]

    init(purchase: PurchaseModel? = nil) {
        if let purchase = purchase {
            self._purchase = State(initialValue: purchase)
            isEditing = true
        } else {
            self._purchase = State(initialValue: PurchaseModel())
            isEditing = false
        }
    }

    var body: some View {
        ZStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 30) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Date")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        CustomDatePickerButton(date: $purchase.date)
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Shop Name")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", text: $purchase.shopName, prompt: Text("Enter shop name").foregroundColor(Color("textSecondary")))
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .darkFramed()
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Threads Purchased")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        ForEach(userService.threads) { thread in
                            VStack {
                                HStack {
                                    Toggle(isOn: Binding(
                                        get: {
                                            withAnimation {
                                                purchase.threadIds.contains(thread.id)
                                            }
                                        },
                                        set: { isOn in
                                            withAnimation {
                                                if isOn {
                                                    purchase.threadIds.append(thread.id)
                                                    quantities[thread.id] = 0.0
                                                } else {
                                                    purchase.threadIds.removeAll { $0 == thread.id }
                                                    quantities.removeValue(forKey: thread.id)
                                                }
                                            }
                                        }
                                    )) {
                                        HStack {
                                            Circle()
                                                .fill(thread.color.color)
                                                .frame(width: 12, height: 12)
                                            Text(thread.name.isEmpty ? "Unnamed" : thread.name)
                                                .font(.system(size: 14))
                                                .foregroundStyle(Color("textMain"))
                                        }
                                    }
                                    .toggleStyle(CustomToggleStyle())
                                }
                                if purchase.threadIds.contains(thread.id) {
                                    HStack {
                                        TextField("", value: Binding(
                                            get: { quantities[thread.id] ?? 0.0 },
                                            set: { quantities[thread.id] = $0 }
                                        ), format: .number)
                                        .foregroundStyle(Color("textMain"))
                                        .font(.system(size: 14))
                                        .keyboardType(.decimalPad)
                                        .multilineTextAlignment(.center)
                                        .darkFramed()
                                        Text("m")
                                            .font(.system(size: 14))
                                            .foregroundStyle(Color("textSecondary"))
                                    }
                                }
                            }
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Total Price")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", value: $purchase.totalPrice, format: .number, prompt: Text("Enter total price").foregroundColor(Color("textSecondary")))
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .keyboardType(.decimalPad)
                            .darkFramed()
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Payment Method")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        HStack {
                            ForEach(PaymentMethod.allCases, id: \.self) { method in
                                Button {
                                    purchase.paymentMethod = method
                                } label: {
                                    Text(method.rawValue)
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundStyle(purchase.paymentMethod == method ? Color("whiteMain") : Color("textMain"))
                                        .padding(.vertical, 10)
                                        .padding(.horizontal, 10)
                                        .frame(maxWidth: .infinity)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(purchase.paymentMethod == method ? Color("accentMain") : Color("backgroundSecondary"))
                                        )
                                }
                            }
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Receipt Photo")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        Button {
                            showSourceSheet = true
                        } label: {
                            ZStack {
                                VStack(spacing: 10) {
                                    Image(systemName: "camera.fill")
                                        .resizable()
                                        .renderingMode(.template)
                                        .scaledToFit()
                                        .foregroundStyle(Color("primaryMain"))
                                        .frame(width: 30, height: 30)
                                        .padding(25)
                                        .background(
                                            Circle()
                                                .fill(Color("whiteMain"))
                                        )
                                    Text("Add receipt photo")
                                        .foregroundStyle(Color("textMain"))
                                        .font(.system(size: 16, weight: .medium))
                                }
                                .padding(.vertical)
                                .colorFramed(color: Color("backgroundSecondary"))
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color("primaryMain"), style: .init(dash: [1, 3]))
                                )
                                if let data = purchase.receiptImageData, let image = UIImage(data: data) {
                                    Image(uiImage: image)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .clipped()
                                }
                            }
                            .frame(height: 200)
                            .frame(maxWidth: .infinity)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Notes")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", text: $purchase.notes, axis: .vertical)
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .lineLimit(3...6)
                            .darkFramed()
                    }
                    
                    Button {
                        purchase.quantities = quantities
                        if isEditing {
                            if let index = userService.purchases.firstIndex(where: { $0.id == purchase.id }) {
                                userService.purchases[index] = purchase
                            }
                        } else {
                            userService.purchases.append(purchase)
                        }
                        dismiss()
                    } label: {
                        Text("Save")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(Color("whiteMain"))
                            .colorFramed(color: Color("primaryMain"))
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, getSafeAreaTop() + 100)
                .padding(.bottom, getSafeAreaBottom() + 40)
            }
        }
        .customHeader(title: isEditing ? "Edit Purchase" : "Add Purchase", isDismiss: true)
        .onAppear {
            quantities = purchase.quantities
        }
        .confirmationDialog("Select Source", isPresented: $showSourceSheet, titleVisibility: .visible) {
            Button("Camera") {
                pickerSource = .camera
                showImagePicker = true
            }
            Button("Photo Library") {
                pickerSource = .photoLibrary
                showImagePicker = true
            }
            Button("Cancel", role: .cancel) {}
        }
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(sourceType: pickerSource) { selectedImage in
                purchase.receiptImageData = selectedImage
            }
        }
    }
}

