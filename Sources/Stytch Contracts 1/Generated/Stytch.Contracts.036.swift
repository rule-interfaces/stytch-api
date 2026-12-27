public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Idp.Oauth.Authorize {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Idp.Oauth.Authorize.Start.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BIDPOAuthAuthorizeStartResponse
        }
    }
}

extension StytchContracts1.B2b.Idp.Oauth.Authorize.Start: HTTP.Interface {}

extension StytchContracts1.B2b.Idp.Oauth.Authorize.Start.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/idp/oauth/authorize/start"
        HTTP.Body.json(StytchContracts1.B2b.Idp.Oauth.Authorize.Start.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Idp.Oauth.Authorize.Start {
    public enum Request {}
}

extension StytchContracts1.B2b.Idp.Oauth.Authorize.Start.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var redirectUri: String
        public var responseType: String
        public var scopes: [String]
        public var organizationId: String?
        public var memberId: String?
        public var sessionToken: String?
        public var sessionJwt: String?
        public var prompt: String?

        public init(
            clientId: String,
            redirectUri: String,
            responseType: String,
            scopes: [String],
            organizationId: String? = nil,
            memberId: String? = nil,
            sessionToken: String? = nil,
            sessionJwt: String? = nil,
            prompt: String? = nil
        ) {
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.responseType = responseType
            self.scopes = scopes
            self.organizationId = organizationId
            self.memberId = memberId
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.prompt = prompt
        }
    }
}
