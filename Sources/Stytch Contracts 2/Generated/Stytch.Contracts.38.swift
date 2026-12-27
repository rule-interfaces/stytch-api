public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Idp.Oauth.Authorize {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Idp.Oauth.Authorize.Start.Request.Create) async throws(Stytch.Failure) -> Stytch.IDPOAuthAuthorizeStartResponse
        }
    }
}

extension StytchContracts2.Idp.Oauth.Authorize.Start: HTTP.Interface {}

extension StytchContracts2.Idp.Oauth.Authorize.Start.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/idp/oauth/authorize/start"
        HTTP.Body.json(StytchContracts2.Idp.Oauth.Authorize.Start.Request.Create.self)
    }
}

extension StytchContracts2.Idp.Oauth.Authorize.Start {
    public enum Request {}
}

extension StytchContracts2.Idp.Oauth.Authorize.Start.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var redirectUri: String
        public var responseType: String
        public var scopes: [String]
        public var userId: String?
        public var sessionToken: String?
        public var sessionJwt: String?
        public var prompt: String?

        public init(
            clientId: String,
            redirectUri: String,
            responseType: String,
            scopes: [String],
            userId: String? = nil,
            sessionToken: String? = nil,
            sessionJwt: String? = nil,
            prompt: String? = nil
        ) {
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.responseType = responseType
            self.scopes = scopes
            self.userId = userId
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.prompt = prompt
        }
    }
}
