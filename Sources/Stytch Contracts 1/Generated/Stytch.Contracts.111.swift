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

extension StytchContracts1.B2b.Sso.Saml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            var url: StytchContracts1.B2b.Sso.Saml.Connections.Url { get }
            var verificationCertificates: StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates { get }
            var encryptionPrivateKeys: StytchContracts1.B2b.Sso.Saml.Connections.EncryptionPrivateKeys { get }
            func update(
                organizationId: String,
                connectionId: String,
                _ headers: StytchContracts1.B2b.Sso.Saml.Connections.Request.UpdateHeaders,
                _ request: StytchContracts1.B2b.Sso.Saml.Connections.Request.Update
            ) async throws(Stytch.Failure) -> Stytch.SSOSAMLUpdateConnectionResponse
        }
    }
}

extension StytchContracts1.B2b.Sso.Saml.Connections: HTTP.Interface {}

extension StytchContracts1.B2b.Sso.Saml.Connections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/b2b/sso/saml"
        \.organizationId
        "connections"
        \.connectionId
        HTTP.Header.record(StytchContracts1.B2b.Sso.Saml.Connections.Request.UpdateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Sso.Saml.Connections.Request.Update.self)
    }
}

extension StytchContracts1.B2b.Sso.Saml.Connections {
    public enum Request {}
}

extension StytchContracts1.B2b.Sso.Saml.Connections.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Sso.Saml.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var idpEntityId: String?
        public var displayName: String?
        public var attributeMapping: JSON?
        public var x509Certificate: String?
        public var idpSsoUrl: String?
        public var samlConnectionImplicitRoleAssignments: [Stytch.SAMLConnectionImplicitRoleAssignment]?
        public var samlGroupImplicitRoleAssignments: [Stytch.SAMLGroupImplicitRoleAssignment]?
        public var alternativeAudienceUri: String?
        public var identityProvider: StytchContracts1.B2b.Sso.Saml.Connections.Request.Update.IdentityProvider?
        public var signingPrivateKey: String?
        public var nameidFormat: String?
        public var alternativeAcsUrl: String?
        public var idpInitiatedAuthDisabled: Bool?
        public var samlEncryptionPrivateKey: String?
        public var allowGatewayCallback: Bool?

        public init(
            idpEntityId: String? = nil,
            displayName: String? = nil,
            attributeMapping: JSON? = nil,
            x509Certificate: String? = nil,
            idpSsoUrl: String? = nil,
            samlConnectionImplicitRoleAssignments: [Stytch.SAMLConnectionImplicitRoleAssignment]? = nil,
            samlGroupImplicitRoleAssignments: [Stytch.SAMLGroupImplicitRoleAssignment]? = nil,
            alternativeAudienceUri: String? = nil,
            identityProvider: StytchContracts1.B2b.Sso.Saml.Connections.Request.Update.IdentityProvider? = nil,
            signingPrivateKey: String? = nil,
            nameidFormat: String? = nil,
            alternativeAcsUrl: String? = nil,
            idpInitiatedAuthDisabled: Bool? = nil,
            samlEncryptionPrivateKey: String? = nil,
            allowGatewayCallback: Bool? = nil
        ) {
            self.idpEntityId = idpEntityId
            self.displayName = displayName
            self.attributeMapping = attributeMapping
            self.x509Certificate = x509Certificate
            self.idpSsoUrl = idpSsoUrl
            self.samlConnectionImplicitRoleAssignments = samlConnectionImplicitRoleAssignments
            self.samlGroupImplicitRoleAssignments = samlGroupImplicitRoleAssignments
            self.alternativeAudienceUri = alternativeAudienceUri
            self.identityProvider = identityProvider
            self.signingPrivateKey = signingPrivateKey
            self.nameidFormat = nameidFormat
            self.alternativeAcsUrl = alternativeAcsUrl
            self.idpInitiatedAuthDisabled = idpInitiatedAuthDisabled
            self.samlEncryptionPrivateKey = samlEncryptionPrivateKey
            self.allowGatewayCallback = allowGatewayCallback
        }
    }
}

extension StytchContracts1.B2b.Sso.Saml.Connections.Request.UpdateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Sso.Saml.Connections.Request.UpdateHeaders {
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

extension StytchContracts1.B2b.Sso.Saml.Connections.Request.Update.IdentityProvider {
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

extension StytchContracts1.B2b.Sso.Saml.Connections.Request.Update {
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
