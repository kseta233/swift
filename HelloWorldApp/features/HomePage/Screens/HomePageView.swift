import SwiftUI

struct HomePageView: View {
    @ObservedObject var viewModel: HomePageViewModel

    var body: some View {
        VStack(spacing: 24) {
            Text("Hello World")
                .font(.largeTitle)
                .bold()

            Button("X") { viewModel.onTapButtonX?() }
                .buttonStyle(.bordered)

            Button("Y") { viewModel.onTapButtonY?() }
                .buttonStyle(.bordered)

            Button("Z") { viewModel.onTapButtonZ?() }
                .buttonStyle(.bordered)
        }
        .padding()
        .navigationTitle("Home")
        .background(viewModel.onCreateNavigationLinks())
    }
}
