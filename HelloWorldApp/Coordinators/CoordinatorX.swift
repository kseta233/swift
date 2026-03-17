import SwiftUI

struct CoordinatorX: View {
    static let named = "CoordinatorX"

    @Binding var selectionCoordinatorName: String?

    var body: some View {
        NavigationLink(
            destination: ScreenView(viewModel: createViewModel()),
            tag: CoordinatorX.named,
            selection: $selectionCoordinatorName
        ) { EmptyView() }.isDetailLink(false)
    }

    private func createViewModel() -> ScreenViewModel {
        let vm = ScreenViewModel()
        vm.title = "Screen X"
        vm.description = "This is the description for Screen X."
        return vm
    }
}
