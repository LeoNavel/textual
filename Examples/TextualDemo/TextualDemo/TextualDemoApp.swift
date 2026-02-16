import SwiftUI

@main
struct TextualDemoApp: App {
  var body: some Scene {
    WindowGroup {
      if #available(iOS 18.0, *) {
      DemoSplitView()
      } else {
        Text("Unavailable")
      }
    }
  }
}
