public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Passwords.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            var start: StytchContracts2.Passwords.Email.Reset.Start { get }
            func create(_ request: StytchContracts2.Passwords.Email.Reset.Request.Create) async throws(Stytch.Failure) -> Stytch.PasswordsEmailResetResponse
        }
    }
}

extension StytchContracts2.Passwords.Email.Reset: HTTP.Interface {}

extension StytchContracts2.Passwords.Email.Reset.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/passwords/email/reset"
        HTTP.Body.json(StytchContracts2.Passwords.Email.Reset.Request.Create.self)
    }
}

extension StytchContracts2.Passwords.Email.Reset {
    public enum Request {}
}

extension StytchContracts2.Passwords.Email.Reset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var password: String
        public var sessionToken: String?
        public var sessionDurationMinutes: Int32?
        public var sessionJwt: String?
        public var codeVerifier: String?
        public var sessionCustomClaims: JSON?
        public var attributes: Stytch.Attributes?
        public var options: Stytch.Options?
        public var telemetryId: String?

        public init(
            token: String,
            password: String,
            sessionToken: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionJwt: String? = nil,
            codeVerifier: String? = nil,
            sessionCustomClaims: JSON? = nil,
            attributes: Stytch.Attributes? = nil,
            options: Stytch.Options? = nil,
            telemetryId: String? = nil
        ) {
            self.token = token
            self.password = password
            self.sessionToken = sessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionJwt = sessionJwt
            self.codeVerifier = codeVerifier
            self.sessionCustomClaims = sessionCustomClaims
            self.attributes = attributes
            self.options = options
            self.telemetryId = telemetryId
        }
    }
}
