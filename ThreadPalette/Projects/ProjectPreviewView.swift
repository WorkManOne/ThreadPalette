import SwiftUI
import UIKit

struct ProjectPreviewView: View {
    let project: ProjectModel
    @EnvironmentObject var userService: UserService

    var body: some View {
        HStack(alignment: .top) {
            ZStack {
                if let imageData = project.imageData, let uiImage = UIImage(data: imageData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 60, height: 60)
                        .clipped()
                } else {
                    Rectangle()
                        .fill(project.status.color.opacity(0.3))
                        .frame(width: 60, height: 60)
                        .overlay(
                            Image(systemName: "scissors")
                                .foregroundStyle(project.status.color)
                        )
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 10))
            VStack(alignment: .leading, spacing: 10) {
                Text(project.name.isEmpty ? "Unnamed Project" : project.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color("textMain"))
                    .multilineTextAlignment(.leading)
                Text(project.status.rawValue)
                    .font(.system(size: 12))
                    .foregroundStyle(Color("whiteMain"))
                    .padding(5)
                    .background(
                        RoundedRectangle(cornerRadius: 5)
                            .fill(project.status.color)
                    )
                if !project.description.isEmpty {
                    Text(project.description)
                        .font(.system(size: 14))
                        .foregroundStyle(Color("textSecondary"))
                        .lineLimit(2)
                }
                HStack {
                    Text("\(project.threadIds.count) threads")
                        .font(.system(size: 12))
                        .foregroundStyle(Color("textSecondary"))
                    if let completionDate = project.completionDate {
                        Text("•")
                            .font(.system(size: 12))
                            .foregroundStyle(Color("textSecondary"))
                        Text(completionDate, style: .date)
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

