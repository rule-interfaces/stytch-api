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

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var search: StytchContracts1.B2b.Organizations.Search { get }
            var metrics: StytchContracts1.B2b.Organizations.Metrics { get }
            var connectedApps: StytchContracts1.B2b.Organizations.ConnectedApps { get }
            var externalId: StytchContracts1.B2b.Organizations.ExternalId { get }
            var members: StytchContracts1.B2b.Organizations.Members { get }
            var member: StytchContracts1.B2b.Organizations.Member { get }
            func create(_ request: StytchContracts1.B2b.Organizations.Request.Create) async throws(Stytch.Failure) -> Stytch.OrganizationCreateResponse
            func get(organizationId: String) async throws(Stytch.Failure) -> Stytch.OrganizationGetResponse
            func update(
                organizationId: String,
                _ headers: StytchContracts1.B2b.Organizations.Request.UpdateHeaders,
                _ request: StytchContracts1.B2b.Organizations.Request.Update
            ) async throws(Stytch.Failure) -> Stytch.OrganizationUpdateResponse
            func delete(organizationId: String, _ headers: StytchContracts1.B2b.Organizations.Request.DeleteHeaders) async throws(Stytch.Failure) -> Stytch.OrganizationDeleteResponse
        }
    }
}

extension StytchContracts1.B2b.Organizations: HTTP.Interface {}

extension StytchContracts1.B2b.Organizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/organizations"
        HTTP.Body.json(StytchContracts1.B2b.Organizations.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/organizations"
        \.organizationId
    }
}

extension StytchContracts1.B2b.Organizations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/b2b/organizations"
        \.organizationId
        HTTP.Header.record(StytchContracts1.B2b.Organizations.Request.UpdateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Organizations.Request.Update.self)
    }
}

extension StytchContracts1.B2b.Organizations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/b2b/organizations"
        \.organizationId
        HTTP.Header.record(StytchContracts1.B2b.Organizations.Request.DeleteHeaders.self)
    }
}

extension StytchContracts1.B2b.Organizations {
    public enum Request {}
}

extension StytchContracts1.B2b.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationName: String
        public var organizationSlug: String?
        public var organizationLogoUrl: String?
        public var trustedMetadata: JSON?
        public var organizationExternalId: String?
        public var ssoJitProvisioning: String?
        public var emailAllowedDomains: [String]?
        public var emailJitProvisioning: String?
        public var emailInvites: String?
        public var authMethods: String?
        public var allowedAuthMethods: [String]?
        public var mfaPolicy: String?
        public var rbacEmailImplicitRoleAssignments: [Stytch.EmailImplicitRoleAssignment]?
        public var mfaMethods: String?
        public var allowedMfaMethods: [String]?
        public var oauthTenantJitProvisioning: String?
        public var allowedOauthTenants: JSON?
        public var claimedEmailDomains: [String]?
        public var firstPartyConnectedAppsAllowedType: StytchContracts1.B2b.Organizations.Request.Create.FirstPartyConnectedAppsAllowedType?
        public var allowedFirstPartyConnectedApps: [String]?
        public var thirdPartyConnectedAppsAllowedType: StytchContracts1.B2b.Organizations.Request.Create.ThirdPartyConnectedAppsAllowedType?
        public var allowedThirdPartyConnectedApps: [String]?

        public init(
            organizationName: String,
            organizationSlug: String? = nil,
            organizationLogoUrl: String? = nil,
            trustedMetadata: JSON? = nil,
            organizationExternalId: String? = nil,
            ssoJitProvisioning: String? = nil,
            emailAllowedDomains: [String]? = nil,
            emailJitProvisioning: String? = nil,
            emailInvites: String? = nil,
            authMethods: String? = nil,
            allowedAuthMethods: [String]? = nil,
            mfaPolicy: String? = nil,
            rbacEmailImplicitRoleAssignments: [Stytch.EmailImplicitRoleAssignment]? = nil,
            mfaMethods: String? = nil,
            allowedMfaMethods: [String]? = nil,
            oauthTenantJitProvisioning: String? = nil,
            allowedOauthTenants: JSON? = nil,
            claimedEmailDomains: [String]? = nil,
            firstPartyConnectedAppsAllowedType: StytchContracts1.B2b.Organizations.Request.Create.FirstPartyConnectedAppsAllowedType? = nil,
            allowedFirstPartyConnectedApps: [String]? = nil,
            thirdPartyConnectedAppsAllowedType: StytchContracts1.B2b.Organizations.Request.Create.ThirdPartyConnectedAppsAllowedType? = nil,
            allowedThirdPartyConnectedApps: [String]? = nil
        ) {
            self.organizationName = organizationName
            self.organizationSlug = organizationSlug
            self.organizationLogoUrl = organizationLogoUrl
            self.trustedMetadata = trustedMetadata
            self.organizationExternalId = organizationExternalId
            self.ssoJitProvisioning = ssoJitProvisioning
            self.emailAllowedDomains = emailAllowedDomains
            self.emailJitProvisioning = emailJitProvisioning
            self.emailInvites = emailInvites
            self.authMethods = authMethods
            self.allowedAuthMethods = allowedAuthMethods
            self.mfaPolicy = mfaPolicy
            self.rbacEmailImplicitRoleAssignments = rbacEmailImplicitRoleAssignments
            self.mfaMethods = mfaMethods
            self.allowedMfaMethods = allowedMfaMethods
            self.oauthTenantJitProvisioning = oauthTenantJitProvisioning
            self.allowedOauthTenants = allowedOauthTenants
            self.claimedEmailDomains = claimedEmailDomains
            self.firstPartyConnectedAppsAllowedType = firstPartyConnectedAppsAllowedType
            self.allowedFirstPartyConnectedApps = allowedFirstPartyConnectedApps
            self.thirdPartyConnectedAppsAllowedType = thirdPartyConnectedAppsAllowedType
            self.allowedThirdPartyConnectedApps = allowedThirdPartyConnectedApps
        }
    }
}

extension StytchContracts1.B2b.Organizations.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var organizationName: String?
        public var organizationSlug: String?
        public var organizationLogoUrl: String?
        public var trustedMetadata: JSON?
        public var organizationExternalId: String?
        public var ssoDefaultConnectionId: String?
        public var ssoJitProvisioning: String?
        public var ssoJitProvisioningAllowedConnections: [String]?
        public var emailAllowedDomains: [String]?
        public var emailJitProvisioning: String?
        public var emailInvites: String?
        public var authMethods: String?
        public var allowedAuthMethods: [String]?
        public var mfaPolicy: String?
        public var rbacEmailImplicitRoleAssignments: [Stytch.EmailImplicitRoleAssignment]?
        public var mfaMethods: String?
        public var allowedMfaMethods: [String]?
        public var oauthTenantJitProvisioning: String?
        public var allowedOauthTenants: JSON?
        public var claimedEmailDomains: [String]?
        public var firstPartyConnectedAppsAllowedType: StytchContracts1.B2b.Organizations.Request.Update.FirstPartyConnectedAppsAllowedType?
        public var allowedFirstPartyConnectedApps: [String]?
        public var thirdPartyConnectedAppsAllowedType: StytchContracts1.B2b.Organizations.Request.Update.ThirdPartyConnectedAppsAllowedType?
        public var allowedThirdPartyConnectedApps: [String]?

        public init(
            organizationName: String? = nil,
            organizationSlug: String? = nil,
            organizationLogoUrl: String? = nil,
            trustedMetadata: JSON? = nil,
            organizationExternalId: String? = nil,
            ssoDefaultConnectionId: String? = nil,
            ssoJitProvisioning: String? = nil,
            ssoJitProvisioningAllowedConnections: [String]? = nil,
            emailAllowedDomains: [String]? = nil,
            emailJitProvisioning: String? = nil,
            emailInvites: String? = nil,
            authMethods: String? = nil,
            allowedAuthMethods: [String]? = nil,
            mfaPolicy: String? = nil,
            rbacEmailImplicitRoleAssignments: [Stytch.EmailImplicitRoleAssignment]? = nil,
            mfaMethods: String? = nil,
            allowedMfaMethods: [String]? = nil,
            oauthTenantJitProvisioning: String? = nil,
            allowedOauthTenants: JSON? = nil,
            claimedEmailDomains: [String]? = nil,
            firstPartyConnectedAppsAllowedType: StytchContracts1.B2b.Organizations.Request.Update.FirstPartyConnectedAppsAllowedType? = nil,
            allowedFirstPartyConnectedApps: [String]? = nil,
            thirdPartyConnectedAppsAllowedType: StytchContracts1.B2b.Organizations.Request.Update.ThirdPartyConnectedAppsAllowedType? = nil,
            allowedThirdPartyConnectedApps: [String]? = nil
        ) {
            self.organizationName = organizationName
            self.organizationSlug = organizationSlug
            self.organizationLogoUrl = organizationLogoUrl
            self.trustedMetadata = trustedMetadata
            self.organizationExternalId = organizationExternalId
            self.ssoDefaultConnectionId = ssoDefaultConnectionId
            self.ssoJitProvisioning = ssoJitProvisioning
            self.ssoJitProvisioningAllowedConnections = ssoJitProvisioningAllowedConnections
            self.emailAllowedDomains = emailAllowedDomains
            self.emailJitProvisioning = emailJitProvisioning
            self.emailInvites = emailInvites
            self.authMethods = authMethods
            self.allowedAuthMethods = allowedAuthMethods
            self.mfaPolicy = mfaPolicy
            self.rbacEmailImplicitRoleAssignments = rbacEmailImplicitRoleAssignments
            self.mfaMethods = mfaMethods
            self.allowedMfaMethods = allowedMfaMethods
            self.oauthTenantJitProvisioning = oauthTenantJitProvisioning
            self.allowedOauthTenants = allowedOauthTenants
            self.claimedEmailDomains = claimedEmailDomains
            self.firstPartyConnectedAppsAllowedType = firstPartyConnectedAppsAllowedType
            self.allowedFirstPartyConnectedApps = allowedFirstPartyConnectedApps
            self.thirdPartyConnectedAppsAllowedType = thirdPartyConnectedAppsAllowedType
            self.allowedThirdPartyConnectedApps = allowedThirdPartyConnectedApps
        }
    }
}

extension StytchContracts1.B2b.Organizations.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Organizations.Request.Create.FirstPartyConnectedAppsAllowedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_ALLOWED": .allAllowed
            case "RESTRICTED": .restricted
            case "NOT_ALLOWED": .notAllowed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allAllowed: "ALL_ALLOWED"
        case .restricted: "RESTRICTED"
        case .notAllowed: "NOT_ALLOWED"
        case .other(let value): value
        }
    }
}

extension StytchContracts1.B2b.Organizations.Request.Create.ThirdPartyConnectedAppsAllowedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_ALLOWED": .allAllowed
            case "RESTRICTED": .restricted
            case "NOT_ALLOWED": .notAllowed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allAllowed: "ALL_ALLOWED"
        case .restricted: "RESTRICTED"
        case .notAllowed: "NOT_ALLOWED"
        case .other(let value): value
        }
    }
}

extension StytchContracts1.B2b.Organizations.Request.Create {
    public enum FirstPartyConnectedAppsAllowedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAllowed
        case restricted
        case notAllowed
        case other(String)
    }
}

extension StytchContracts1.B2b.Organizations.Request.Create {
    public enum ThirdPartyConnectedAppsAllowedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAllowed
        case restricted
        case notAllowed
        case other(String)
    }
}

extension StytchContracts1.B2b.Organizations.Request.UpdateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Organizations.Request.UpdateHeaders {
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

extension StytchContracts1.B2b.Organizations.Request.Update.FirstPartyConnectedAppsAllowedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_ALLOWED": .allAllowed
            case "RESTRICTED": .restricted
            case "NOT_ALLOWED": .notAllowed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allAllowed: "ALL_ALLOWED"
        case .restricted: "RESTRICTED"
        case .notAllowed: "NOT_ALLOWED"
        case .other(let value): value
        }
    }
}

extension StytchContracts1.B2b.Organizations.Request.Update.ThirdPartyConnectedAppsAllowedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_ALLOWED": .allAllowed
            case "RESTRICTED": .restricted
            case "NOT_ALLOWED": .notAllowed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allAllowed: "ALL_ALLOWED"
        case .restricted: "RESTRICTED"
        case .notAllowed: "NOT_ALLOWED"
        case .other(let value): value
        }
    }
}

extension StytchContracts1.B2b.Organizations.Request.Update {
    public enum FirstPartyConnectedAppsAllowedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAllowed
        case restricted
        case notAllowed
        case other(String)
    }
}

extension StytchContracts1.B2b.Organizations.Request.Update {
    public enum ThirdPartyConnectedAppsAllowedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAllowed
        case restricted
        case notAllowed
        case other(String)
    }
}

extension StytchContracts1.B2b.Organizations.Request.DeleteHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Organizations.Request.DeleteHeaders {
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
