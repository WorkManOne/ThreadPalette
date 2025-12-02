import SwiftUI
import UIKit

struct EditProjectView: View {
    let isEditing: Bool
    @State private var project: ProjectModel
    @EnvironmentObject var userService: UserService
    @Environment(\.dismiss) var dismiss

    @State private var showImagePicker = false
    @State private var pickerSource: UIImagePickerController.SourceType = .photoLibrary
    @State private var showSourceSheet = false
    @State private var selectedThreadIds: Set<UUID> = []
    @State private var threadUsage: [UUID: Double] = [:]

    init(project: ProjectModel? = nil) {
        if let project = project {
            self._project = State(initialValue: project)
            isEditing = true
        } else {
            self._project = State(initialValue: ProjectModel())
            isEditing = false
        }
    }

    var body: some View {
        ZStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 30) {
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Project Photo")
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
                                if let data = project.imageData, let image = UIImage(data: data) {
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
                        Text("Project Name")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", text: $project.name, prompt: Text("Enter project name").foregroundColor(Color("textSecondary")))
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .darkFramed()
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Description")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", text: $project.description, axis: .vertical)
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .lineLimit(3...6)
                            .darkFramed()
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Status")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        HStack {
                            ForEach(ProjectStatus.allCases.prefix(3), id: \.self) { status in
                                Button {
                                    project.status = status
                                    project.completionDate = nil
                                } label: {
                                    Text(status.rawValue)
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundStyle(project.status == status ? Color("whiteMain") : Color("textMain"))
                                        .padding(.vertical, 10)
                                        .padding(.horizontal, 10)
                                        .frame(maxWidth: .infinity)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(project.status == status ? status.color : Color("backgroundSecondary"))
                                        )
                                }
                            }
                        }
                        HStack {
                            ForEach(ProjectStatus.allCases.suffix(2), id: \.self) { status in
                                Button {
                                    project.status = status
                                    project.completionDate = nil
                                    if project.status == .completed {
                                        project.completionDate = Date()
                                    }
                                } label: {
                                    Text(status.rawValue)
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundStyle(project.status == status ? Color("whiteMain") : Color("textMain"))
                                        .padding(.vertical, 10)
                                        .padding(.horizontal, 10)
                                        .frame(maxWidth: .infinity)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(project.status == status ? status.color : Color("backgroundSecondary"))
                                        )
                                }
                            }
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Threads Used")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        ForEach(userService.threads) { thread in
                            VStack {
                                HStack {
                                    Toggle(isOn: Binding(
                                        get: {
                                            withAnimation {
                                                project.threadIds.contains(thread.id)
                                            }
                                            },
                                        set: { isOn in
                                            withAnimation {
                                                if isOn {
                                                    project.threadIds.append(thread.id)
                                                    threadUsage[thread.id] = 0.0
                                                } else {
                                                    project.threadIds.removeAll { $0 == thread.id }
                                                    threadUsage.removeValue(forKey: thread.id)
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

                                if project.threadIds.contains(thread.id) {
                                    HStack {
                                        TextField("", value: Binding(
                                            get: { threadUsage[thread.id] ?? 0.0 },
                                            set: { threadUsage[thread.id] = $0 }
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
                        Text("Start Date")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        CustomDatePickerButton(date: $project.startDate)
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Priority")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        CustomSlider(value: $project.priority, range: 1...10)
                            .darkFramed()
                        Text("Priority: \(project.priority)/10")
                            .font(.system(size: 14))
                            .foregroundStyle(Color("textSecondary"))
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Notes")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color("textMain"))
                        TextField("", text: $project.notes, axis: .vertical)
                            .foregroundStyle(Color("textMain"))
                            .font(.system(size: 16))
                            .lineLimit(3...6)
                            .darkFramed()
                    }
                    
                    Button {
                        project.threadUsage = threadUsage
                        if isEditing {
                            if let index = userService.projects.firstIndex(where: { $0.id == project.id }) {
                                userService.projects[index] = project
                            }
                        } else {
                            userService.projects.append(project)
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
        .customHeader(title: isEditing ? "Edit Project" : "Add Project", isDismiss: true)
        .onAppear {
            selectedThreadIds = Set(project.threadIds)
            threadUsage = project.threadUsage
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
                project.imageData = selectedImage
            }
        }
    }
}

