public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Sessions.Authenticate.Request.Create) async throws(Stytch.Failure) -> Stytch.SessionAuthenticateResponse
        }
    }
}

extension StytchContracts2.Sessions.Authenticate: HTTP.Interface {}

extension StytchContracts2.Sessions.Authenticate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sessions/authenticate"
        HTTP.Body.json(StytchContracts2.Sessions.Authenticate.Request.Create.self)
    }
}

extension StytchContracts2.Sessions.Authenticate {
    public enum Request {}
}

extension StytchContracts2.Sessions.Authenticate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sessionToken: String?
        public var sessionDurationMinutes: Int32?
        public var sessionJwt: String?
        public var sessionCustomClaims: JSON?
        public var authorizationCheck: Stytch.SessionAuthorizationCheck?

        public init(
            sessionToken: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionJwt: String? = nil,
            sessionCustomClaims: JSON? = nil,
            authorizationCheck: Stytch.SessionAuthorizationCheck? = nil
        ) {
            self.sessionToken = sessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionJwt = sessionJwt
            self.sessionCustomClaims = sessionCustomClaims
            self.authorizationCheck = authorizationCheck
        }
    }
}
