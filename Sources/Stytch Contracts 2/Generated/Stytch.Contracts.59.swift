public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Passwords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StrengthCheck: StrengthCheck.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Passwords.StrengthCheck.Request.Create) async throws(Stytch.Failure) -> Stytch.PasswordStrengthCheckResponse
        }
    }
}

extension StytchContracts2.Passwords.StrengthCheck: HTTP.Interface {}

extension StytchContracts2.Passwords.StrengthCheck.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/passwords/strength_check"
        HTTP.Body.json(StytchContracts2.Passwords.StrengthCheck.Request.Create.self)
    }
}

extension StytchContracts2.Passwords.StrengthCheck {
    public enum Request {}
}

extension StytchContracts2.Passwords.StrengthCheck.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var password: String
        public var email: String?

        public init(password: String, email: String? = nil) {
            self.password = password
            self.email = email
        }
    }
}
