public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Discovery.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Discovery.Organizations.Create.Request.Create) async throws(Stytch.Failure) -> Stytch.DiscoveryOrganizationsCreateResponse
        }
    }
}

extension StytchContracts1.B2b.Discovery.Organizations.Create: HTTP.Interface {}

extension StytchContracts1.B2b.Discovery.Organizations.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/discovery/organizations/create"
        HTTP.Body.json(StytchContracts1.B2b.Discovery.Organizations.Create.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Discovery.Organizations.Create {
    public enum Request {}
}

extension StytchContracts1.B2b.Discovery.Organizations.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var intermediateSessionToken: String
        public var sessionDurationMinutes: Int32?
        public var sessionCustomClaims: JSON?
        public var organizationName: String?
        public var organizationSlug: String?
        public var organizationExternalId: String?
        public var organizationLogoUrl: String?
        public var trustedMetadata: JSON?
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
        public var firstPartyConnectedAppsAllowedType: StytchContracts1.B2b.Discovery.Organizations.Create.Request.Create.FirstPartyConnectedAppsAllowedType?
        public var allowedFirstPartyConnectedApps: [String]?
        public var thirdPartyConnectedAppsAllowedType: StytchContracts1.B2b.Discovery.Organizations.Create.Request.Create.ThirdPartyConnectedAppsAllowedType?
        public var allowedThirdPartyConnectedApps: [String]?
        public var telemetryId: String?

        public init(
            intermediateSessionToken: String,
            sessionDurationMinutes: Int32? = nil,
            sessionCustomClaims: JSON? = nil,
            organizationName: String? = nil,
            organizationSlug: String? = nil,
            organizationExternalId: String? = nil,
            organizationLogoUrl: String? = nil,
            trustedMetadata: JSON? = nil,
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
            firstPartyConnectedAppsAllowedType: StytchContracts1.B2b.Discovery.Organizations.Create.Request.Create.FirstPartyConnectedAppsAllowedType? = nil,
            allowedFirstPartyConnectedApps: [String]? = nil,
            thirdPartyConnectedAppsAllowedType: StytchContracts1.B2b.Discovery.Organizations.Create.Request.Create.ThirdPartyConnectedAppsAllowedType? = nil,
            allowedThirdPartyConnectedApps: [String]? = nil,
            telemetryId: String? = nil
        ) {
            self.intermediateSessionToken = intermediateSessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionCustomClaims = sessionCustomClaims
            self.organizationName = organizationName
            self.organizationSlug = organizationSlug
            self.organizationExternalId = organizationExternalId
            self.organizationLogoUrl = organizationLogoUrl
            self.trustedMetadata = trustedMetadata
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
            self.firstPartyConnectedAppsAllowedType = firstPartyConnectedAppsAllowedType
            self.allowedFirstPartyConnectedApps = allowedFirstPartyConnectedApps
            self.thirdPartyConnectedAppsAllowedType = thirdPartyConnectedAppsAllowedType
            self.allowedThirdPartyConnectedApps = allowedThirdPartyConnectedApps
            self.telemetryId = telemetryId
        }
    }
}

extension StytchContracts1.B2b.Discovery.Organizations.Create.Request.Create.FirstPartyConnectedAppsAllowedType {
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

extension StytchContracts1.B2b.Discovery.Organizations.Create.Request.Create.ThirdPartyConnectedAppsAllowedType {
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

extension StytchContracts1.B2b.Discovery.Organizations.Create.Request.Create {
    public enum FirstPartyConnectedAppsAllowedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAllowed
        case restricted
        case notAllowed
        case other(String)
    }
}

extension StytchContracts1.B2b.Discovery.Organizations.Create.Request.Create {
    public enum ThirdPartyConnectedAppsAllowedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAllowed
        case restricted
        case notAllowed
        case other(String)
    }
}
