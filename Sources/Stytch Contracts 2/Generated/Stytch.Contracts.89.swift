public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Webauthn.Register {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Webauthn.Register.Start.Request.Create) async throws(Stytch.Failure) -> Stytch.WebAuthnRegisterStartResponse
        }
    }
}

extension StytchContracts2.Webauthn.Register.Start: HTTP.Interface {}

extension StytchContracts2.Webauthn.Register.Start.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webauthn/register/start"
        HTTP.Body.json(StytchContracts2.Webauthn.Register.Start.Request.Create.self)
    }
}

extension StytchContracts2.Webauthn.Register.Start {
    public enum Request {}
}

extension StytchContracts2.Webauthn.Register.Start.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var domain: String
        public var userAgent: String?
        public var authenticatorType: String?
        public var returnPasskeyCredentialOptions: Bool?
        public var overrideId: String?
        public var overrideName: String?
        public var overrideDisplayName: String?
        public var useBase64UrlEncoding: Bool?

        public init(
            userId: String,
            domain: String,
            userAgent: String? = nil,
            authenticatorType: String? = nil,
            returnPasskeyCredentialOptions: Bool? = nil,
            overrideId: String? = nil,
            overrideName: String? = nil,
            overrideDisplayName: String? = nil,
            useBase64UrlEncoding: Bool? = nil
        ) {
            self.userId = userId
            self.domain = domain
            self.userAgent = userAgent
            self.authenticatorType = authenticatorType
            self.returnPasskeyCredentialOptions = returnPasskeyCredentialOptions
            self.overrideId = overrideId
            self.overrideName = overrideName
            self.overrideDisplayName = overrideDisplayName
            self.useBase64UrlEncoding = useBase64UrlEncoding
        }
    }
}
