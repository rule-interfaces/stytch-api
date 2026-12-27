public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Passwords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StrengthCheck: StrengthCheck.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Passwords.StrengthCheck.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BPasswordStrengthCheckResponse
        }
    }
}

extension StytchContracts1.B2b.Passwords.StrengthCheck: HTTP.Interface {}

extension StytchContracts1.B2b.Passwords.StrengthCheck.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/passwords/strength_check"
        HTTP.Body.json(StytchContracts1.B2b.Passwords.StrengthCheck.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Passwords.StrengthCheck {
    public enum Request {}
}

extension StytchContracts1.B2b.Passwords.StrengthCheck.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var password: String
        public var emailAddress: String?

        public init(password: String, emailAddress: String? = nil) {
            self.password = password
            self.emailAddress = emailAddress
        }
    }
}
