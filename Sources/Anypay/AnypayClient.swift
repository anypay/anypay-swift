import Foundation

/// Settings for an ``AnypayClient``.
public struct AnypayConfiguration: Sendable, Equatable {
  /// Where requests go. Defaults to ``Anypay/defaultBaseURL``.
  public var baseURL: URL
  /// The merchant access token, if any. Never printed: see ``description``.
  public var accessToken: String?
  /// The `User-Agent` header sent with every request.
  public var userAgent: String

  public init(
    baseURL: URL = Anypay.defaultBaseURL,
    accessToken: String? = nil,
    userAgent: String = "anypay-swift/\(Anypay.version)"
  ) {
    self.baseURL = baseURL
    self.accessToken = accessToken
    self.userAgent = userAgent
  }
}

extension AnypayConfiguration: CustomStringConvertible {
  /// A string form that is safe to log: the access token is redacted.
  public var description: String {
    let token = accessToken == nil ? "nil" : "<redacted>"
    return "AnypayConfiguration(baseURL: \(baseURL.absoluteString), accessToken: \(token), userAgent: \(userAgent))"
  }
}

extension AnypayConfiguration: CustomDebugStringConvertible {
  public var debugDescription: String { description }
}

/// The Anypay API client.
///
/// This is a placeholder: it holds configuration only. Operations (invoices, payment requests,
/// accounts, webhooks, events) will be generated from anypay-spec.
public struct AnypayClient: Sendable {
  public let configuration: AnypayConfiguration

  public init(configuration: AnypayConfiguration = AnypayConfiguration()) {
    self.configuration = configuration
  }

  /// Creates a client for the production API with an optional access token.
  public init(accessToken: String?, baseURL: URL = Anypay.defaultBaseURL) {
    self.init(configuration: AnypayConfiguration(baseURL: baseURL, accessToken: accessToken))
  }
}
