import SwiftUI
import ObjectiveC

struct ContentView: View {
    @AppStorage("isLiquidGlassDisabled")
    var isLiquidGlassDisabled: Bool = true

    var body: some View {
        TabView {
            Tab("Test", systemImage: "tray.and.arrow.down.fill") {
                VStack {
                    Toggle(isOn: $isLiquidGlassDisabled) {
                        Text("Should LG be disabled?")
                        Text("Note, this requires the app to be restarted.")
                        Text("I think this works on a per-window/scene basis, but doesn't work for hot reloading within an app.")
                    }
                }
            }

            Tab("Second tab", systemImage: "tray.and.arrow.up.fill") {
                Text ("Second tab")
            }
        }
    }
}

#Preview {
    ContentView()
}
