import SwiftUI

struct MotiveIngressGate<Content: View, Loader: View>: View {
    private let loader: Loader
    private let content: Content
    @StateObject private var viewModel = MotiveLanePilot()

    init(loader: Loader, @ViewBuilder content: () -> Content) {
        self.loader = loader
        self.content = content()
    }

    init() where Content == EmptyView, Loader == EmptyView {
        self.loader = EmptyView()
        self.content = EmptyView()
    }

    var body: some View {
        ZStack {
            switch viewModel.activeSurface {
            case .deskFloor:
                content
            case .browseLane:
                browseChrome
            case .warmupLane:
                loader
            }
        }
    }

    private var browseChrome: some View {
        VStack {
            consentBar
            browseBody
        }
    }

    @ViewBuilder
    private var consentBar: some View {
        if viewModel.isConsentVisible {
            Button("Agree") {
                withAnimation {
                    viewModel.activeSurface = .deskFloor
                }
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 32)
            .padding(.vertical, 12)
            .background(.black)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .padding()
        }
    }

    @ViewBuilder
    private var browseBody: some View {
        if let url = viewModel.relayAxisURLString {
            MotiveWebSheet(url: url, viewModel: viewModel)
        }
    }
}
