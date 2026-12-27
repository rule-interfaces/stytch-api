public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attach: Attach.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Oauth.Attach.Request.Create) async throws(Stytch.Failure) -> Stytch.OAuthAttachResponse
        }
    }
}

extension StytchContracts2.Oauth.Attach: HTTP.Interface {}

extension StytchContracts2.Oauth.Attach.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/oauth/attach"
        HTTP.Body.json(StytchContracts2.Oauth.Attach.Request.Create.self)
    }
}

extension StytchContracts2.Oauth.Attach {
    public enum Request {}
}

extension StytchContracts2.Oauth.Attach.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var userId: String?
        public var sessionToken: String?
        public var sessionJwt: String?

        public init(provider: String, userId: String? = nil, sessionToken: String? = nil, sessionJwt: String? = nil) {
            self.provider = provider
            self.userId = userId
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
        }
    }
}
