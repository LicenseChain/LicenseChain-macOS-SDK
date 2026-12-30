import XCTest
@testable import LicenseChain

final class ActivationHelpersTests: XCTestCase {
    func testRejectsEmptyActivationInputsBeforeCallingTheApi() async {
        let client = LicenseChain(apiKey: "test-api-key")

        do {
            _ = try await client.activate(licenseKey: " ")
            XCTFail("expected empty license key to fail")
        } catch LicenseChainError.validationError(let message) {
            XCTAssertTrue(message.contains("license_key"))
        } catch {
            XCTFail("unexpected error \(error)")
        }

        do {
            _ = try await client.deactivate(licenseKey: "KEY-1", activationToken: " ")
            XCTFail("expected empty activation token to fail")
        } catch LicenseChainError.validationError(let message) {
            XCTAssertTrue(message.contains("activation_token"))
        } catch {
            XCTFail("unexpected error \(error)")
        }
    }
}
