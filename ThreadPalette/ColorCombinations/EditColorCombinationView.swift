import SwiftUI
import UIKit

struct EditColorCombinationView: View {
    let isEditing: Bool
    @State private var combination: ColorCombinationModel
    @EnvironmentObject var userService: UserService
    @Environment(\.dismiss) var dismiss

    @State private var showImagePicker = false
    @State private var pickerSource: UIImagePickerController.SourceType = .photoLibrary
    @State private var showSourceSheet = false

    init(combination: ColorCombinationModel? = nil) {
        if let combination = combination {
            self._combination = State(initialValue: combination)
            isEditing = true
        } else {
            self._combination = State(initialValue: ColorCombinationModel())
            isEditing = false
        }
    }

    var body: some View {
        ZStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 30) {
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Combination Photo")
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
                                    Text("Add a photo")
                                        .foregroundStyle(Color("textMain"))
                                        .font(.system(size: 16, weight: .medium))
                                    Text("Tap to upload image")
                                        .foregroundStyle(Color("primaryMain"))
                                        .font(.system(size: 14))
                                        .padding(.bottom)
                                    Text("+ Choose Photo")
                                        .foregroundStyle(Color("whiteMain"))
                                        .font(.system(size: 16, weight: .medium))
                                        .padding(.horizontal)
                                        .padding(.vertical, 10)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(Color("accentMain"))
                                        )
                                }
                                .padding(.vertical)
                                .colorFramed(color: Color("backgroundSecondary"))
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color("primaryMain"), style: .init(dash: [1, 3]))
                                )
                                if let data = combination.imageData, let image = UIImage(data: data) {
                                    Image(uiImage: image)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .clipped()
                                }
                            }
                            .frame(height: 250)
                            .frame(maxWidth: .infinity)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Combination Name")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", text: $combination.name, prompt: Text("Enter combination name").foregroundColor(Color("textSecondary")))
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .darkFramed()
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Select Colors")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        ForEach(userService.threads) { thread in
                            Toggle(isOn: Binding(
                                get: { combination.colorIds.contains(thread.id) },
                                set: { isOn in
                                    if isOn {
                                        combination.colorIds.append(thread.id)
                                    } else {
                                        combination.colorIds.removeAll { $0 == thread.id }
                                    }
                                }
                            )) {
                                HStack {
                                    Circle()
                                        .fill(thread.color.color)
                                        .frame(width: 20, height: 20)
                                    Text(thread.name.isEmpty ? "Unnamed" : thread.name)
                                        .font(.system(size: 14))
                                        .foregroundStyle(Color("textMain"))
                                }
                            }
                            .toggleStyle(CustomToggleStyle())
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Category")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        HStack {
                            ForEach(CombinationCategory.allCases.prefix(3), id: \.self) { category in
                                Button {
                                    combination.category = category
                                } label: {
                                    Text(category.rawValue)
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundStyle(combination.category == category ? Color("whiteMain") : Color("textMain"))
                                        .padding(.vertical, 10)
                                        .padding(.horizontal, 10)
                                        .frame(maxWidth: .infinity)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(combination.category == category ? Color("accentMain") : Color("backgroundSecondary"))
                                        )
                                }
                            }
                        }
                        HStack {
                            ForEach(CombinationCategory.allCases.suffix(3), id: \.self) { category in
                                Button {
                                    combination.category = category
                                } label: {
                                    Text(category.rawValue)
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundStyle(combination.category == category ? Color("whiteMain") : Color("textMain"))
                                        .padding(.vertical, 10)
                                        .padding(.horizontal, 10)
                                        .frame(maxWidth: .infinity)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(combination.category == category ? Color("accentMain") : Color("backgroundSecondary"))
                                        )
                                }
                            }
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Rating")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        HStack {
                            ForEach(0..<5) { index in
                                Button {
                                    combination.rating = index + 1
                                } label: {
                                    Image(systemName: index < combination.rating ? "star.fill" : "star")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 50, height: 50)
                                        .foregroundStyle(Color.accentMain)
                                }


                            }
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Description")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", text: $combination.description, axis: .vertical)
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .lineLimit(3...6)
                            .darkFramed()
                    }
                    
                    Button {
                        if isEditing {
                            if let index = userService.colorCombinations.firstIndex(where: { $0.id == combination.id }) {
                                userService.colorCombinations[index] = combination
                            }
                        } else {
                            userService.colorCombinations.append(combination)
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
        .customHeader(title: isEditing ? "Edit Combination" : "Add Combination", isDismiss: true)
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
                combination.imageData = selectedImage
            }
        }
    }
}

