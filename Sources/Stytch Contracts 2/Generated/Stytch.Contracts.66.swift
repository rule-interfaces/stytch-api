public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Passwords.Session {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Passwords.Session.Reset.Request.Create) async throws(Stytch.Failure) -> Stytch.PasswordsSessionResetResponse
        }
    }
}

extension StytchContracts2.Passwords.Session.Reset: HTTP.Interface {}

extension StytchContracts2.Passwords.Session.Reset.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/passwords/session/reset"
        HTTP.Body.json(StytchContracts2.Passwords.Session.Reset.Request.Create.self)
    }
}

extension StytchContracts2.Passwords.Session.Reset {
    public enum Request {}
}

extension StytchContracts2.Passwords.Session.Reset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var password: String
        public var sessionToken: String?
        public var sessionJwt: String?
        public var sessionDurationMinutes: Int32?
        public var sessionCustomClaims: JSON?
        public var telemetryId: String?

        public init(password: String, sessionToken: String? = nil, sessionJwt: String? = nil, sessionDurationMinutes: Int32? = nil, sessionCustomClaims: JSON? = nil, telemetryId: String? = nil) {
            self.password = password
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionCustomClaims = sessionCustomClaims
            self.telemetryId = telemetryId
        }
    }
}
