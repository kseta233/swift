import SwiftUI

struct HomePageCoordinator: View {
    static let named = "HomePageCoordinator"

    @State private var destinationCoordinatorName: String?
    @StateObject private var homePageViewModel = HomePageViewModel()

    var body: some View {
        NavigationView {
            HomePageView(viewModel: homePageViewModel)
                .onAppear { makeHomePageViewModel() }
        }
        .navigationViewStyle(.stack)
    }

    private func makeHomePageViewModel() {
        homePageViewModel.onCreateNavigationLinks = createNavigationLink
        homePageViewModel.onTapButtonX = goToX
        homePageViewModel.onTapButtonY = goToY
        homePageViewModel.onTapButtonZ = goToZ
    }

    private func createNavigationLink() -> AnyView {
        AnyView(Group {
            CoordinatorX(selectionCoordinatorName: $destinationCoordinatorName)
            CoordinatorY(selectionCoordinatorName: $destinationCoordinatorName)
            CoordinatorZ(selectionCoordinatorName: $destinationCoordinatorName)
        })
    }

    func goToX() { destinationCoordinatorName = CoordinatorX.named }
    func goToY() { destinationCoordinatorName = CoordinatorY.named }
    func goToZ() { destinationCoordinatorName = CoordinatorZ.named }
}

#Preview { HomePageCoordinator() }
