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

extension StytchContracts1.B2b.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Saml: Saml.Interface, Sendable {
        public protocol Interface {
            var connections: StytchContracts1.B2b.Sso.Saml.Connections { get }
            func create(
                organizationId: String,
                _ headers: StytchContracts1.B2b.Sso.Saml.Request.CreateHeaders,
                _ request: StytchContracts1.B2b.Sso.Saml.Request.Create
            ) async throws(Stytch.Failure) -> Stytch.SSOSAMLCreateConnectionResponse
        }
    }
}

extension StytchContracts1.B2b.Sso.Saml: HTTP.Interface {}

extension StytchContracts1.B2b.Sso.Saml.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/sso/saml"
        \.organizationId
        HTTP.Header.record(StytchContracts1.B2b.Sso.Saml.Request.CreateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Sso.Saml.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Sso.Saml {
    public enum Request {}
}

extension StytchContracts1.B2b.Sso.Saml.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Sso.Saml.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var identityProvider: StytchContracts1.B2b.Sso.Saml.Request.Create.IdentityProvider?

        public init(displayName: String? = nil, identityProvider: StytchContracts1.B2b.Sso.Saml.Request.Create.IdentityProvider? = nil) {
            self.displayName = displayName
            self.identityProvider = identityProvider
        }
    }
}

extension StytchContracts1.B2b.Sso.Saml.Request.CreateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Sso.Saml.Request.CreateHeaders {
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

extension StytchContracts1.B2b.Sso.Saml.Request.Create.IdentityProvider {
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

extension StytchContracts1.B2b.Sso.Saml.Request.Create {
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
