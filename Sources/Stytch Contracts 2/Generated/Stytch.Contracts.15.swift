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
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Sessions.Revoke.Request.Create) async throws(Stytch.Failure) -> Stytch.SessionRevokeResponse
        }
    }
}

extension StytchContracts2.Sessions.Revoke: HTTP.Interface {}

extension StytchContracts2.Sessions.Revoke.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sessions/revoke"
        HTTP.Body.json(StytchContracts2.Sessions.Revoke.Request.Create.self)
    }
}

extension StytchContracts2.Sessions.Revoke {
    public enum Request {}
}

extension StytchContracts2.Sessions.Revoke.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sessionId: String?
        public var sessionToken: String?
        public var sessionJwt: String?

        public init(sessionId: String? = nil, sessionToken: String? = nil, sessionJwt: String? = nil) {
            self.sessionId = sessionId
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
        }
    }
}
