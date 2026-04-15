import SwiftUI

enum Hebrew {
    static let darkGreen = Color(red: 0.05, green: 0.15, blue: 0.08)
    static let forest = Color(red: 0.08, green: 0.22, blue: 0.12)
    static let emerald = Color(red: 0.15, green: 0.45, blue: 0.25)
    static let gold = Color(red: 0.85, green: 0.72, blue: 0.30)
    static let goldLight = Color(red: 0.95, green: 0.85, blue: 0.50)
    static let cream = Color(red: 0.92, green: 0.88, blue: 0.78)
    static let ink = Color(red: 0.90, green: 0.87, blue: 0.80)
    static let faint = Color(red: 0.55, green: 0.52, blue: 0.45)
    static let bg = Color(red: 0.03, green: 0.08, blue: 0.04)
}

struct ScrollBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [Hebrew.bg, Hebrew.darkGreen, Hebrew.bg],
                           startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
            Canvas { ctx, size in
                for i in 0..<20 {
                    let y = CGFloat(i) * size.height / 20
                    ctx.stroke(Path { p in p.move(to: CGPoint(x: 0, y: y)); p.addLine(to: CGPoint(x: size.width, y: y)) },
                               with: .color(Hebrew.emerald.opacity(0.05)), lineWidth: 0.5)
                }
            }.ignoresSafeArea()
        }
    }
}

struct HebrewCard: ViewModifier {
    func body(content: Content) -> some View {
        content.padding(16)
            .background(RoundedRectangle(cornerRadius: 12).fill(Hebrew.darkGreen.opacity(0.6)))
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(Hebrew.gold.opacity(0.2), lineWidth: 1))
    }
}

struct HebrewDivider: View {
    var body: some View {
        HStack(spacing: 8) {
            Rectangle().fill(LinearGradient(colors: [.clear, Hebrew.gold.opacity(0.3), .clear], startPoint: .leading, endPoint: .trailing)).frame(height: 1)
            Text("✡")
                .font(.system(size: 10))
                .foregroundColor(Hebrew.gold.opacity(0.5))
            Rectangle().fill(LinearGradient(colors: [.clear, Hebrew.gold.opacity(0.3), .clear], startPoint: .leading, endPoint: .trailing)).frame(height: 1)
        }.padding(.vertical, 6)
    }
}

extension View {
    func hebrewCard() -> some View { modifier(HebrewCard()) }
}
