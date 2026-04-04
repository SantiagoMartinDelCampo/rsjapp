import SwiftUI

struct MainTabView: View {

    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(selectedTab: $selectedTab)
                .tabItem {
                    Label("Inicio", systemImage: "house.fill")
                }
                .tag(0)

            DirectoryView()
                .tabItem {
                    Label("Directorio", systemImage: "person.2.fill")
                }
                .tag(1)

            ServicesView()
                .tabItem {
                    Label("Servicios", systemImage: "cross.case.fill")
                }
                .tag(2)

            PatientProgressView(selectedTab: $selectedTab)
                .tabItem {
                    Label("Mi Salud", systemImage: "heart.fill")
                }
                .tag(3)

            MoreView()
                .tabItem {
                    Label("Más", systemImage: "ellipsis")
                }
                .tag(4)
        }
        .tint(Theme.navy)
    }
}

#Preview {
    MainTabView()
        .environmentObject(HospitalDataService())
}
