import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Sso.Oidc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func update(
                organizationId: String,
                connectionId: String,
                _ headers: StytchContracts1.B2b.Sso.Oidc.Connections.Request.UpdateHeaders,
                _ request: StytchContracts1.B2b.Sso.Oidc.Connections.Request.Update
            ) async throws(Stytch.Failure) -> Stytch.SSOOIDCUpdateConnectionResponse
        }
    }
}

extension StytchContracts1.B2b.Sso.Oidc.Connections: HTTP.Interface {}

extension StytchContracts1.B2b.Sso.Oidc.Connections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/b2b/sso/oidc"
        \.organizationId
        "connections"
        \.connectionId
        HTTP.Header.record(StytchContracts1.B2b.Sso.Oidc.Connections.Request.UpdateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Sso.Oidc.Connections.Request.Update.self)
    }
}

extension StytchContracts1.B2b.Sso.Oidc.Connections {
    public enum Request {}
}

extension StytchContracts1.B2b.Sso.Oidc.Connections.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Sso.Oidc.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var clientId: String?
        public var clientSecret: String?
        public var issuer: String?
        public var authorizationUrl: String?
        public var tokenUrl: String?
        public var userinfoUrl: String?
        public var jwksUrl: String?
        public var identityProvider: StytchContracts1.B2b.Sso.Oidc.Connections.Request.Update.IdentityProvider?
        public var customScopes: String?
        public var attributeMapping: JSON?

        public init(
            displayName: String? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
            issuer: String? = nil,
            authorizationUrl: String? = nil,
            tokenUrl: String? = nil,
            userinfoUrl: String? = nil,
            jwksUrl: String? = nil,
            identityProvider: StytchContracts1.B2b.Sso.Oidc.Connections.Request.Update.IdentityProvider? = nil,
            customScopes: String? = nil,
            attributeMapping: JSON? = nil
        ) {
            self.displayName = displayName
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.issuer = issuer
            self.authorizationUrl = authorizationUrl
            self.tokenUrl = tokenUrl
            self.userinfoUrl = userinfoUrl
            self.jwksUrl = jwksUrl
            self.identityProvider = identityProvider
            self.customScopes = customScopes
            self.attributeMapping = attributeMapping
        }
    }
}

extension StytchContracts1.B2b.Sso.Oidc.Connections.Request.UpdateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Sso.Oidc.Connections.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Stytch-Member-Session")
        public var xStytchMemberSession: String?
        @Named("X-Stytch-Member-SessionJWT")
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Sso.Oidc.Connections.Request.Update.IdentityProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "classlink": .classlink
            case "cyberark": .cyberark
            case "duo": .duo
            case "generic": .generic
            case "google-workspace": .googleWorkspace
            case "jumpcloud": .jumpcloud
            case "keycloak": .keycloak
            case "miniorange": .miniorange
            case "microsoft-entra": .microsoftEntra
            case "okta": .okta
            case "onelogin": .onelogin
            case "pingfederate": .pingfederate
            case "rippling": .rippling
            case "salesforce": .salesforce
            case "shibboleth": .shibboleth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .classlink: "classlink"
        case .cyberark: "cyberark"
        case .duo: "duo"
        case .generic: "generic"
        case .googleWorkspace: "google-workspace"
        case .jumpcloud: "jumpcloud"
        case .keycloak: "keycloak"
        case .miniorange: "miniorange"
        case .microsoftEntra: "microsoft-entra"
        case .okta: "okta"
        case .onelogin: "onelogin"
        case .pingfederate: "pingfederate"
        case .rippling: "rippling"
        case .salesforce: "salesforce"
        case .shibboleth: "shibboleth"
        case .other(let value): value
        }
    }
}

extension StytchContracts1.B2b.Sso.Oidc.Connections.Request.Update {
    public enum IdentityProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case classlink
        case cyberark
        case duo
        case generic
        case googleWorkspace
        case jumpcloud
        case keycloak
        case miniorange
        case microsoftEntra
        case okta
        case onelogin
        case pingfederate
        case rippling
        case salesforce
        case shibboleth
        case other(String)
    }
}
