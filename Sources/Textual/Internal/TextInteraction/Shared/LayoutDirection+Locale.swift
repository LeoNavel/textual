import Foundation
import SwiftUI

@available(iOS 18.0, *)
extension LayoutDirection {
  static func localeBased(locale: Locale = .current) -> LayoutDirection {
    switch locale.language.characterDirection {
    case .rightToLeft:
      return .rightToLeft
    case .leftToRight:
      return .leftToRight
    case .topToBottom, .bottomToTop, .unknown:
      return .leftToRight
    @unknown default:
      return .leftToRight
    }
  }
}
