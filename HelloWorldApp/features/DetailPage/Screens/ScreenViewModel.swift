import Foundation

final class ScreenViewModel: ObservableObject {
    @Published var title: String
    @Published var description: String

    init(title: String = "", description: String = "") {
        self.title = title
        self.description = description
    }
}
