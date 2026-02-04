import SwiftUI

// NB: Enables environment resolution in `TableStyle`

@available(iOS 18.0, *)
extension StructuredText {
  struct ResolvedTableStyle<S: TableStyle>: View {
    private let style: S
    private let configuration: S.Configuration

    init(_ style: S, configuration: S.Configuration) {
      self.style = style
      self.configuration = configuration
    }

    var body: S.Body {
      style.makeBody(configuration: configuration)
    }
  }
}

@available(iOS 18.0, *)
extension StructuredText.TableStyle {
  @MainActor func resolve(configuration: Configuration) -> some View {
    StructuredText.ResolvedTableStyle(self, configuration: configuration)
  }
}
