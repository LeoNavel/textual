import SwiftUI

@available(iOS 18.0, *)
struct LinkAttribute: TextAttribute {
  var url: URL

  init(_ url: URL) {
    self.url = url
  }
}

@available(iOS 18.0, *)
extension Text.Layout.Run {
  var url: URL? {
    self[LinkAttribute.self]?.url
  }
}
