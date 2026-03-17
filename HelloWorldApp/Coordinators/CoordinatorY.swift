import SwiftUI

struct CoordinatorY: View {
    static let named = "CoordinatorY"

    @Binding var selectionCoordinatorName: String?

    var body: some View {
        NavigationLink(
            destination: ScreenView(viewModel: createViewModel()),
            tag: CoordinatorY.named,
            selection: $selectionCoordinatorName
        ) { EmptyView() }.isDetailLink(false)
    }

    private func createViewModel() -> ScreenViewModel {
        let vm = ScreenViewModel()
        vm.title = "Screen Y"
        vm.description = "This is the description for Screen Y."
        return vm
    }
}
