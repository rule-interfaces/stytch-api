public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Passwords.Discovery.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            var start: StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Start { get }
            func create(_ request: StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BPasswordsDiscoveryEmailResetResponse
        }
    }
}

extension StytchContracts1.B2b.Passwords.Discovery.Email.Reset: HTTP.Interface {}

extension StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/passwords/discovery/email/reset"
        HTTP.Body.json(StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Passwords.Discovery.Email.Reset {
    public enum Request {}
}

extension StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var passwordResetToken: String
        public var password: String
        public var pkceCodeVerifier: String?

        public init(passwordResetToken: String, password: String, pkceCodeVerifier: String? = nil) {
            self.passwordResetToken = passwordResetToken
            self.password = password
            self.pkceCodeVerifier = pkceCodeVerifier
        }
    }
}
