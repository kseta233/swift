import SwiftUI

struct ScreenView: View {
    @ObservedObject var viewModel: ScreenViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text(viewModel.title)
                .font(.largeTitle)
                .bold()
            Text(viewModel.description)
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    ScreenView(viewModel: ScreenViewModel(title: "Preview Title", description: "Preview description."))
}
