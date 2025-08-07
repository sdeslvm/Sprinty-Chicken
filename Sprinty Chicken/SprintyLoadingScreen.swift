import SwiftUI

// MARK: - Протоколы для улучшения расширяемости

protocol ProgressDisplayable {
    var progressPercentage: Int { get }
}

protocol BackgroundProviding {
    associatedtype BackgroundContent: View
    func makeBackground() -> BackgroundContent
}

// MARK: - Расширенная структура загрузки

struct SprintyLoadingOverlay: View, ProgressDisplayable {
    let progress: Double
    @State private var pulse = false
    var progressPercentage: Int { Int(progress * 100) }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Фон: logo + затемнение
                Image("logo")
                    .resizable()
                    .scaledToFill()
                    .frame(width: geo.size.width, height: geo.size.height)
                    .clipped()
                    .ignoresSafeArea()
                    .overlay(Color.black.opacity(0.45))

                VStack {
                    Spacer()
                    // Пульсирующий логотип
                    Image("logo")
    .resizable()
    .scaledToFit()
    .frame(width: geo.size.width * 0.38)
    .scaleEffect(pulse ? 1.02 : 0.82)
    .shadow(color: .black.opacity(0.25), radius: 16, y: 8)
    .animation(Animation.easeInOut(duration: 1.1).repeatForever(autoreverses: true), value: pulse)
    .onAppear { pulse = true }
    .padding(.bottom, 36)
                    // Прогрессбар и проценты
                    VStack(spacing: 14) {
                        Text("Loading \(progressPercentage)%")
                            .font(.system(size: 24, weight: .medium))
                            .foregroundColor(.white)
                            .shadow(radius: 1)
                        SprintyProgressBar(value: progress)
                            .frame(width: geo.size.width * 0.52, height: 10)
                    }
                    .padding(14)
                    .background(Color.black.opacity(0.22))
                    .cornerRadius(14)
                    .padding(.bottom, geo.size.height * 0.18)
                    Spacer()
                }
                .frame(width: geo.size.width, height: geo.size.height)
            }
        }
    }
}

// MARK: - Фоновые представления

struct SprintyBackground: View, BackgroundProviding {
    func makeBackground() -> some View {
        Image("background")
            .resizable()
            .scaledToFill()
            .ignoresSafeArea()
    }
    
    var body: some View {
        makeBackground()
    }
}

// MARK: - Индикатор прогресса с анимацией

struct SprintyProgressBar: View {
    let value: Double
    
    var body: some View {
        GeometryReader { geometry in
            progressContainer(in: geometry)
        }
    }
    
    private func progressContainer(in geometry: GeometryProxy) -> some View {
        ZStack(alignment: .leading) {
            backgroundTrack(height: geometry.size.height)
            progressTrack(in: geometry)
        }
    }
    
    private func backgroundTrack(height: CGFloat) -> some View {
        RoundedRectangle(cornerRadius: height/2)
            .fill(
                LinearGradient(
                    gradient: Gradient(colors: [Color(hex: "#23272F").opacity(0.7), Color(hex: "#3B3F4A").opacity(0.7)]),
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .frame(height: height)
            .overlay(
                RoundedRectangle(cornerRadius: height/2)
                    .stroke(Color.white.opacity(0.22), lineWidth: 1.2)
            )
            .shadow(color: Color.black.opacity(0.15), radius: 3, y: 2)
    }
    
    private func progressTrack(in geometry: GeometryProxy) -> some View {
        let width = CGFloat(value) * geometry.size.width
        let height = geometry.size.height
        return ZStack(alignment: .top) {
            RoundedRectangle(cornerRadius: height/2)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [Color(hex: "#FFE259"), Color(hex: "#F3D614"), Color(hex: "#FFD700")]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(width: width, height: height)
                .shadow(color: Color.yellow.opacity(0.24), radius: 6, y: 2)
            // Глянцевый блик сверху
            RoundedRectangle(cornerRadius: height/2)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [Color.white.opacity(0.45), Color.white.opacity(0.04)]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: width, height: height * 0.55)
                .offset(y: height * -0.23)
        }
        .animation(.linear(duration: 0.2), value: value)
    }
}

// MARK: - Превью

#Preview("Vertical") {
    SprintyLoadingOverlay(progress: 0.2)
}

#Preview("Horizontal") {
    SprintyLoadingOverlay(progress: 0.2)
        .previewInterfaceOrientation(.landscapeRight)
}

