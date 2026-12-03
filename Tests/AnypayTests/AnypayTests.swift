import Foundation
import Testing

@testable import Anypay

@Suite("Configuration")
struct ConfigurationTests {
  @Test func defaultsPointAtProduction() {
    let client = AnypayClient()
    #expect(client.configuration.baseURL.absoluteString == "https://api.anypayx.com")
    #expect(client.configuration.accessToken == nil)
    #expect(client.configuration.userAgent == "anypay-swift/\(Anypay.version)")
  }

  @Test func acceptsTokenAndBaseURL() throws {
    let url = try #require(URL(string: "http://localhost:8000"))
    let client = AnypayClient(accessToken: "test-token", baseURL: url)
    #expect(client.configuration.accessToken == "test-token")
    #expect(client.configuration.baseURL == url)
  }

  @Test func descriptionRedactsTheToken() {
    let config = AnypayConfiguration(accessToken: "super-secret-token")
    for text in [config.description, config.debugDescription, "\(config)", String(reflecting: config)] {
      #expect(!text.contains("super-secret-token"))
      #expect(text.contains("<redacted>"))
    }
  }
}

@Suite("Event types")
struct EventTypeTests {
  @Test(arguments: [
    "com.anypayx.invoice.paid.v1",
    "com.anypayx.invoice.created.v1",
    "com.anypayx.payment.confirmed.v12",
    "com.anypayx.invoice.payment2.received.v1",
  ])
  func accepts(_ type: String) {
    #expect(Anypay.isEventType(type))
  }

  @Test(arguments: [
    "",
    "com.anypay.invoice.paid.v1",  // old namespace
    "anypay.invoice.paid.v1",
    "com.anypayx.invoice.v1",  // needs resource and action
    "com.anypayx.invoice.paid",  // needs a version
    "com.anypayx.invoice.paid.v0",
    "com.anypayx.invoice.paid.v01",
    "com.anypayx.Invoice.paid.v1",
    "com.anypayx.invoice_x.paid.v1",
    "com.anypayx.invoice..paid.v1",
    "com.anypayx.1invoice.paid.v1",
    "com.anypayx.invoice.paid.v1.",
    "com.anypayx.invoice.paid.vx",
    "com.anypayx.invoice.paid.v1\n",
  ])
  func rejects(_ type: String) {
    #expect(!Anypay.isEventType(type))
  }
}
