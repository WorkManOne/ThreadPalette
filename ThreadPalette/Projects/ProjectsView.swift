import SwiftUI

struct ProjectsView: View {
    @EnvironmentObject var userService: UserService

    var body: some View {
        ZStack {
            ScrollView {
                LazyVStack(spacing: 15) {
                    ForEach(userService.projects) { project in
                        NavigationLink {
                            EditProjectView(project: project)
                        } label: {
                            ProjectPreviewView(project: project)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, getSafeAreaTop() + 100)
                .padding(.bottom, getSafeAreaBottom() + 200)
            }
            NavigationLink {
                EditProjectView()
            } label: {
                Text("+ Add Project")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color("whiteMain"))
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 30)
                            .fill(Color("accentMain"))
                    )
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
            .padding(.bottom, getSafeAreaBottom() + 120)
        }
        .customHeader(title: "My Projects")
    }
}

