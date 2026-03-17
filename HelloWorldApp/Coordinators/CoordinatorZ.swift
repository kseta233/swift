import SwiftUI

struct CoordinatorZ: View {
    static let named = "CoordinatorZ"

    @Binding var selectionCoordinatorName: String?

    var body: some View {
        NavigationLink(
            destination: ScreenView(viewModel: createViewModel()),
            tag: CoordinatorZ.named,
            selection: $selectionCoordinatorName
        ) { EmptyView() }.isDetailLink(false)
    }

    private func createViewModel() -> ScreenViewModel {
        let vm = ScreenViewModel()
        vm.title = "Screen Z"
        vm.description = "This is the description for Screen Z."
        return vm
    }
}
