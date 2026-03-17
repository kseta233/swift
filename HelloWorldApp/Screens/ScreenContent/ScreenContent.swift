import SwiftUI

protocol ScreenContent: View {
    associatedtype ViewModel: ScreenContentViewModel
    var viewModel: ViewModel { get }
}

extension ScreenContent {
    func renderNavigationLinks() -> some View {
        viewModel.onCreateNavigationLinks()
    }
}
