import SwiftUI

class ScreenContentViewModel: ObservableObject {
    var onCreateNavigationLinks: () -> AnyView = { AnyView(EmptyView()) }
}
