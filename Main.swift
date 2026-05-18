import SwiftUI

struct TubeLightMaterial: View {
    @Environment(\.colorScheme) private var colorScheme
    
    var mainGlowColor: Color = Color.orange
    var glowColor: Color = Color.pink
    
    var flipped: Bool = true
    var progress: CGFloat
    var halfSize: CGFloat
    
    private var easedProgress: CGFloat {
        0.5 + (UnitCurve.easeIn.value(at: progress) * 0.5)
    }
    
    private var alphaProgress: CGFloat {
        UnitCurve.easeIn.value(at: progress)
    }
    
    var body: some View {
        GeometryReader { geo in
            
            let size = geo.size
            
            let center = CGPoint(x: size.width - halfSize, y: 0 )
            
            ZStack {
                Rectangle()
                    .fill(
                        AngularGradient(
                            stops: [
                                .init(color: mainGlowColor, location: 0),
                                .init(color: mainGlowColor.opacity(0.001), location: easedProgress * 0.49),
                                .init(color: mainGlowColor.opacity(0.001), location: 1)
                            ],
                            center: .init(
                                x: center.x / size.width,
                                y: center.y / size.height
                            )
                        )
                    )
                    .blendMode(colorScheme == .light ? .plusDarker : .plusLighter)
                
                Rectangle()
                    .fill(
                        AngularGradient(
                            stops: [
                                .init(
                                    color: glowColor.opacity(easedProgress * 0.65),
                                    location: 0
                                ),
                                .init(
                                    color: glowColor.opacity(0.001),
                                    location: easedProgress * 0.35
                                ),
                                .init(
                                    color: glowColor.opacity(0.001),
                                    location: 1
                                )
                            ],
                            center: .init(
                                x: center.x / size.width,
                                y: center.y / size.height
                            )
                        )
                    )
                    .blendMode(colorScheme == .light ? .plusDarker : .plusLighter)
            }
            .scaleEffect(x: flipped ? -1 : 1, y: 1, anchor: .center)
            .mask {
                let start: CGFloat = 0.04
                let end: CGFloat   = 0.99
                
                LinearGradient(
                    stops: [
                        .init(color: .white, location: 0),
                        .init(color: .white, location: start),
                        .init(color: .white.opacity(0.7),  location: start + (end - start) * 0.25),
                        .init(color: .white.opacity(0.35), location: start + (end - start) * 0.55),
                        .init(color: .white.opacity(0.15), location: start + (end - start) * 0.80),
                        .init(color: .clear, location: end),
                        .init(color: .clear, location: 1)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            }
            .compositingGroup()
            .opacity(alphaProgress)
        }
    }
}
#Preview("Preview"){
    @Previewable @State var progress = 0.5
    @Previewable @State var halfSize = 100.0
    HStack(spacing: 0) {
        // Tube Light Overlay
        TubeLightMaterial(
            mainGlowColor: .yellow,
            glowColor: .orange,
            flipped: false,
            progress: progress,
            halfSize: halfSize
        )
        TubeLightMaterial(
            mainGlowColor: .yellow,
            glowColor: .orange,
            flipped: true,
            progress: progress,
            halfSize: halfSize
        )
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .safeAreaInset(edge: .bottom) {
        VStack {
            Group{
                Slider(value: $progress, in: 0.0...1.0) {
                    Text("Progress")
                }
                Slider(value: $halfSize, in: 0.0...150.0) {
                    Text("HalfSize")
                }
            }
            .padding()
        }
        .padding()
    }
}
