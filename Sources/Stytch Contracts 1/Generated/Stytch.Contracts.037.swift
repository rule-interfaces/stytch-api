public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Idp.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            var start: StytchContracts1.B2b.Idp.Oauth.Authorize.Start { get }
            func create(_ request: StytchContracts1.B2b.Idp.Oauth.Authorize.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BIDPOAuthAuthorizeResponse
        }
    }
}

extension StytchContracts1.B2b.Idp.Oauth.Authorize: HTTP.Interface {}

extension StytchContracts1.B2b.Idp.Oauth.Authorize.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/idp/oauth/authorize"
        HTTP.Body.json(StytchContracts1.B2b.Idp.Oauth.Authorize.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Idp.Oauth.Authorize {
    public enum Request {}
}

extension StytchContracts1.B2b.Idp.Oauth.Authorize.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var consentGranted: Bool
        public var scopes: [String]
        public var clientId: String
        public var redirectUri: String
        public var responseType: String
        public var organizationId: String?
        public var memberId: String?
        public var sessionToken: String?
        public var sessionJwt: String?
        public var prompt: String?
        public var state: String?
        public var nonce: String?
        public var codeChallenge: String?
        public var resources: [String]?

        public init(
            consentGranted: Bool,
            scopes: [String],
            clientId: String,
            redirectUri: String,
            responseType: String,
            organizationId: String? = nil,
            memberId: String? = nil,
            sessionToken: String? = nil,
            sessionJwt: String? = nil,
            prompt: String? = nil,
            state: String? = nil,
            nonce: String? = nil,
            codeChallenge: String? = nil,
            resources: [String]? = nil
        ) {
            self.consentGranted = consentGranted
            self.scopes = scopes
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.responseType = responseType
            self.organizationId = organizationId
            self.memberId = memberId
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.prompt = prompt
            self.state = state
            self.nonce = nonce
            self.codeChallenge = codeChallenge
            self.resources = resources
        }
    }
}
