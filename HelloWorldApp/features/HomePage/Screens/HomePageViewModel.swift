import SwiftUI

final class HomePageViewModel: ObservableObject {
    var onCreateNavigationLinks: () -> AnyView = { AnyView(EmptyView()) }
    var onTapButtonX: (() -> Void)?
    var onTapButtonY: (() -> Void)?
    var onTapButtonZ: (() -> Void)?
}
