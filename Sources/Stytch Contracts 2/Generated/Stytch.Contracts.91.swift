public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Webauthn.Authenticate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Webauthn.Authenticate.Start.Request.Create) async throws(Stytch.Failure) -> Stytch.WebAuthnAuthenticateStartResponse
        }
    }
}

extension StytchContracts2.Webauthn.Authenticate.Start: HTTP.Interface {}

extension StytchContracts2.Webauthn.Authenticate.Start.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webauthn/authenticate/start"
        HTTP.Body.json(StytchContracts2.Webauthn.Authenticate.Start.Request.Create.self)
    }
}

extension StytchContracts2.Webauthn.Authenticate.Start {
    public enum Request {}
}

extension StytchContracts2.Webauthn.Authenticate.Start.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var userId: String?
        public var returnPasskeyCredentialOptions: Bool?
        public var useBase64UrlEncoding: Bool?

        public init(domain: String, userId: String? = nil, returnPasskeyCredentialOptions: Bool? = nil, useBase64UrlEncoding: Bool? = nil) {
            self.domain = domain
            self.userId = userId
            self.returnPasskeyCredentialOptions = returnPasskeyCredentialOptions
            self.useBase64UrlEncoding = useBase64UrlEncoding
        }
    }
}
