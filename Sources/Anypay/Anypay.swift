import Foundation

/// Constants and helpers shared by every part of the Anypay SDK.
public enum Anypay {
  /// The SDK version. Bumped by the release process; `0.0.0` until the first release.
  public static let version = "0.0.0"

  /// The production API, `https://api.anypayx.com`.
  public static let defaultBaseURL = URL(string: "https://api.anypayx.com")!

  /// The prefix of every Anypay CloudEvents `type`.
  public static let eventTypePrefix = "com.anypayx."

  /// Reports whether `type` is a well-formed Anypay CloudEvents type,
  /// `com.anypayx.<resource>.<action>.v<N>`, for example `com.anypayx.invoice.paid.v1`.
  ///
  /// This is the same pattern anypay-spec's event linter enforces.
  public static func isEventType(_ type: String) -> Bool {
    guard type.hasPrefix(eventTypePrefix) else { return false }
    let parts = type.dropFirst(eventTypePrefix.count).split(
      separator: ".", omittingEmptySubsequences: false)
    // At least <resource>.<action>, then the version.
    guard parts.count >= 3, let version = parts.last else { return false }
    for segment in parts.dropLast() where !isNameSegment(segment) {
      return false
    }
    return isVersionSegment(version)
  }

  /// `[a-z][a-z0-9]*`
  private static func isNameSegment(_ s: Substring) -> Bool {
    guard let first = s.first, first.isASCII, first.isLowercase else { return false }
    return s.allSatisfy { $0.isASCII && ($0.isLowercase || $0.isNumber) }
  }

  /// `v[1-9][0-9]*`
  private static func isVersionSegment(_ s: Substring) -> Bool {
    guard s.first == "v" else { return false }
    let digits = s.dropFirst()
    guard let lead = digits.first, lead != "0" else { return false }
    return digits.allSatisfy { $0.isASCII && $0.isNumber }
  }
}
