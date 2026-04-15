import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            CalculatorView()
                .tabItem { Label("Calculate", systemImage: "function") }
                .tag(0)

            AlphabetView()
                .tabItem { Label("Alphabet", systemImage: "aleph.resize") }
                .tag(1)

            NotableView()
                .tabItem { Label("Numbers", systemImage: "number.circle.fill") }
                .tag(2)
        }
        .tint(Hebrew.gold)
    }
}

#Preview { ContentView() }
