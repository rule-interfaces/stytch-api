public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Oauth.Discovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Oauth.Discovery.Authenticate.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BOAuthDiscoveryAuthenticateResponse
        }
    }
}

extension StytchContracts1.B2b.Oauth.Discovery.Authenticate: HTTP.Interface {}

extension StytchContracts1.B2b.Oauth.Discovery.Authenticate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/oauth/discovery/authenticate"
        HTTP.Body.json(StytchContracts1.B2b.Oauth.Discovery.Authenticate.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Oauth.Discovery.Authenticate {
    public enum Request {}
}

extension StytchContracts1.B2b.Oauth.Discovery.Authenticate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var discoveryOauthToken: String
        public var sessionToken: String?
        public var sessionDurationMinutes: Int32?
        public var sessionJwt: String?
        public var sessionCustomClaims: JSON?
        public var pkceCodeVerifier: String?

        public init(
            discoveryOauthToken: String,
            sessionToken: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionJwt: String? = nil,
            sessionCustomClaims: JSON? = nil,
            pkceCodeVerifier: String? = nil
        ) {
            self.discoveryOauthToken = discoveryOauthToken
            self.sessionToken = sessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionJwt = sessionJwt
            self.sessionCustomClaims = sessionCustomClaims
            self.pkceCodeVerifier = pkceCodeVerifier
        }
    }
}
