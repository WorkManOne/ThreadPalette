import SwiftUI
import UIKit

struct EditThreadView: View {
    let isEditing: Bool
    @State private var thread: ThreadModel
    @EnvironmentObject var userService: UserService
    @Environment(\.dismiss) var dismiss

    @State private var showImagePicker = false
    @State private var pickerSource: UIImagePickerController.SourceType = .photoLibrary
    @State private var showSourceSheet = false

    init(thread: ThreadModel? = nil) {
        if let thread = thread {
            self._thread = State(initialValue: thread)
            isEditing = true
        } else {
            self._thread = State(initialValue: ThreadModel())
            isEditing = false
        }
    }

    var body: some View {
        ZStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 30) {
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Thread Photo")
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
                                if let data = thread.imageData, let image = UIImage(data: data) {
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
                        Text("Thread Name")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", text: $thread.name, prompt: Text("Enter thread name").foregroundColor(Color("textSecondary")))
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .darkFramed()
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Color")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 10) {
                                ForEach(ThreadColor.allCases, id: \.self) { color in
                                    Button {
                                        thread.color = color
                                    } label: {
                                        ZStack {
                                            Circle()
                                                .fill(color.color)
                                                .frame(width: 40, height: 40)
                                            if thread.color == color {
                                                Image(systemName: "checkmark")
                                                    .foregroundStyle(Color("whiteMain"))
                                                    .font(.system(size: 14, weight: .bold))
                                            }
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal, 15)
                        }
                        .padding(.horizontal, -15)
                        .darkFramed()
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Meterage (meters)")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", value: $thread.meterage, format: .number, prompt: Text("Enter meterage").foregroundColor(Color("textSecondary")))
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .keyboardType(.decimalPad)
                            .darkFramed()
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Weight")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        HStack {
                            ForEach(ThreadWeight.allCases, id: \.self) { weight in
                                Button {
                                    thread.weight = weight
                                } label: {
                                    Text(weight.rawValue)
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundStyle(thread.weight == weight ? Color("whiteMain") : Color("textMain"))
                                        .padding(.vertical, 12)
                                        .padding(.horizontal, 12)
                                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(thread.weight == weight ? Color("accentMain") : Color("backgroundSecondary"))
                                        )
                                }
                            }
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Material")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        HStack {
                            ForEach(ThreadMaterial.allCases.prefix(4), id: \.self) { material in
                                Button {
                                    thread.material = material
                                } label: {
                                    Text(material.rawValue)
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundStyle(thread.material == material ? Color("whiteMain") : Color("textMain"))
                                        .padding(.vertical, 12)
                                        .padding(.horizontal, 12)
                                        .frame(maxWidth: .infinity)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(thread.material == material ? Color("accentMain") : Color("backgroundSecondary"))
                                        )
                                }
                            }
                        }
                        HStack {
                            ForEach(ThreadMaterial.allCases.suffix(3), id: \.self) { material in
                                Button {
                                    thread.material = material
                                } label: {
                                    Text(material.rawValue)
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundStyle(thread.material == material ? Color("whiteMain") : Color("textMain"))
                                        .padding(.vertical, 12)
                                        .padding(.horizontal, 12)
                                        .frame(maxWidth: .infinity)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(thread.material == material ? Color("accentMain") : Color("backgroundSecondary"))
                                        )
                                }
                            }
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Brand")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", text: $thread.brand, prompt: Text("Enter brand name").foregroundColor(Color("textSecondary")))
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .darkFramed()
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Price")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", value: $thread.price, format: .number, prompt: Text("Enter price").foregroundColor(Color("textSecondary")))
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .keyboardType(.decimalPad)
                            .darkFramed()
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Remaining (meters)")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", value: $thread.remaining, format: .number, prompt: Text("Enter remaining").foregroundColor(Color("textSecondary")))
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .keyboardType(.decimalPad)
                            .darkFramed()
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Notes")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", text: $thread.notes, axis: .vertical)
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .lineLimit(3...6)
                            .darkFramed()
                    }
                    
                    Button {
                        if isEditing {
                            if let index = userService.threads.firstIndex(where: { $0.id == thread.id }) {
                                userService.threads[index] = thread
                            }
                        } else {
                            userService.threads.append(thread)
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
        .customHeader(title: isEditing ? "Edit Thread" : "Add Thread", isDismiss: true)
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
                thread.imageData = selectedImage
            }
        }
    }
}

