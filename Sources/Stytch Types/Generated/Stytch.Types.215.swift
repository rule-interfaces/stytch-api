public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var organizationName: String
        public var organizationLogoUrl: String
        public var organizationSlug: String
        public var ssoJitProvisioning: String
        public var ssoJitProvisioningAllowedConnections: [String]
        public var ssoActiveConnections: [Stytch.ActiveSSOConnection]
        public var emailAllowedDomains: [String]
        public var emailJitProvisioning: String
        public var emailInvites: String
        public var authMethods: String
        public var allowedAuthMethods: [String]
        public var mfaPolicy: String
        public var rbacEmailImplicitRoleAssignments: [Stytch.EmailImplicitRoleAssignment]
        public var mfaMethods: String
        public var allowedMfaMethods: [String]
        public var oauthTenantJitProvisioning: String
        public var claimedEmailDomains: [String]
        public var firstPartyConnectedAppsAllowedType: String
        public var allowedFirstPartyConnectedApps: [String]
        public var thirdPartyConnectedAppsAllowedType: String
        public var allowedThirdPartyConnectedApps: [String]
        public var customRoles: [Stytch.CustomRole]
        public var trustedMetadata: JSON?
        public var createdAt: String?
        public var updatedAt: String?
        public var organizationExternalId: String?
        public var ssoDefaultConnectionId: String?
        public var scimActiveConnection: Stytch.ActiveSCIMConnection?
        public var allowedOauthTenants: JSON?

        public init(
            organizationId: String,
            organizationName: String,
            organizationLogoUrl: String,
            organizationSlug: String,
            ssoJitProvisioning: String,
            ssoJitProvisioningAllowedConnections: [String],
            ssoActiveConnections: [Stytch.ActiveSSOConnection],
            emailAllowedDomains: [String],
            emailJitProvisioning: String,
            emailInvites: String,
            authMethods: String,
            allowedAuthMethods: [String],
            mfaPolicy: String,
            rbacEmailImplicitRoleAssignments: [Stytch.EmailImplicitRoleAssignment],
            mfaMethods: String,
            allowedMfaMethods: [String],
            oauthTenantJitProvisioning: String,
            claimedEmailDomains: [String],
            firstPartyConnectedAppsAllowedType: String,
            allowedFirstPartyConnectedApps: [String],
            thirdPartyConnectedAppsAllowedType: String,
            allowedThirdPartyConnectedApps: [String],
            customRoles: [Stytch.CustomRole],
            trustedMetadata: JSON? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            organizationExternalId: String? = nil,
            ssoDefaultConnectionId: String? = nil,
            scimActiveConnection: Stytch.ActiveSCIMConnection? = nil,
            allowedOauthTenants: JSON? = nil
        ) {
            self.organizationId = organizationId
            self.organizationName = organizationName
            self.organizationLogoUrl = organizationLogoUrl
            self.organizationSlug = organizationSlug
            self.ssoJitProvisioning = ssoJitProvisioning
            self.ssoJitProvisioningAllowedConnections = ssoJitProvisioningAllowedConnections
            self.ssoActiveConnections = ssoActiveConnections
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
            self.claimedEmailDomains = claimedEmailDomains
            self.firstPartyConnectedAppsAllowedType = firstPartyConnectedAppsAllowedType
            self.allowedFirstPartyConnectedApps = allowedFirstPartyConnectedApps
            self.thirdPartyConnectedAppsAllowedType = thirdPartyConnectedAppsAllowedType
            self.allowedThirdPartyConnectedApps = allowedThirdPartyConnectedApps
            self.customRoles = customRoles
            self.trustedMetadata = trustedMetadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationExternalId = organizationExternalId
            self.ssoDefaultConnectionId = ssoDefaultConnectionId
            self.scimActiveConnection = scimActiveConnection
            self.allowedOauthTenants = allowedOauthTenants
        }
    }
}
