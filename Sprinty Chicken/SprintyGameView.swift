import SwiftUI
import Foundation

struct SprintyEntryScreen: View {
    @StateObject private var loader: SprintyWebLoader

    init(loader: SprintyWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            SprintyWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                SprintyProgressIndicator(value: percent)
            case .failure(let err):
                SprintyErrorIndicator(err: err) // err теперь String
            case .noConnection:
                SprintyOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct SprintyProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            SprintyLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct SprintyErrorIndicator: View {
    let err: String // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct SprintyOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
