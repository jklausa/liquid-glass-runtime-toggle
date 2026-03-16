import SwiftUI
import ObjectiveC

@main
struct LiquidGlassRuntimeSwitcherApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }

    init() {
        Bundle.swizzleInfoDictionary()
    }
}

extension Bundle {
    static func swizzleInfoDictionary() {
        guard #available(iOS 26.0, *) else { return }

        let originalSelector = #selector(getter: infoDictionary)
        let swizzledSelector = #selector(getter: swizzledInfoDictionary)

        guard let original = class_getInstanceMethod(Self.self, originalSelector),
              let swizzled = class_getInstanceMethod(Self.self, swizzledSelector)
        else { return }

        method_exchangeImplementations(original, swizzled)
    }

    @objc private var swizzledInfoDictionary: NSDictionary? {
        let dict = NSMutableDictionary(
            dictionary: self.swizzledInfoDictionary ?? [:]
        )

        dict["UIDesignRequiresCompatibility"] = UserDefaults.standard.bool(forKey: "isLiquidGlassDisabled")

        return dict
    }
}
