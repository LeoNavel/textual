import SwiftUI

/// Applies a bold font trait.
@available(iOS 18.0, *)
public struct BoldProperty: TextProperty {
  /// Creates a bold property.
  public init() {}

  public func apply(in attributes: inout AttributeContainer, environment: TextEnvironmentValues) {
    let font = attributes.font ?? environment.font ?? .body
    attributes.font = font.bold()
  }
}

@available(iOS 18.0, *)
extension TextProperty where Self == BoldProperty {
  /// Applies a bold font trait.
  public static var bold: Self { .init() }
}
