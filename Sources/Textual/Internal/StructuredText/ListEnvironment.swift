import SwiftUI

@available(iOS 18.0, *)
extension EnvironmentValues {
  @Entry var listItemSpacing: FontScaled<StructuredText.BlockSpacing> = .fontScaled(top: 0.25)
  @Entry var resolvedListItemSpacing: StructuredText.BlockSpacing = .init()
  @Entry var listItemSpacingEnabled: Bool = false
}
