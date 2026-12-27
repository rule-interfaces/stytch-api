public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b {
    public struct Organizations: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var organizations: Stytch.Path.B2b.Organizations { .init(contract: contract) }
}

extension Stytch.Path.B2b.Organizations {
    public func create(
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
    ) async throws(Stytch.Failure) -> Stytch.OrganizationCreateResponse {
        try await self.contract.b2b.organizations.create(
            StytchContracts1.B2b.Organizations.Request.Create(
                organizationName: organizationName,
                organizationSlug: organizationSlug,
                organizationLogoUrl: organizationLogoUrl,
                trustedMetadata: trustedMetadata,
                organizationExternalId: organizationExternalId,
                ssoJitProvisioning: ssoJitProvisioning,
                emailAllowedDomains: emailAllowedDomains,
                emailJitProvisioning: emailJitProvisioning,
                emailInvites: emailInvites,
                authMethods: authMethods,
                allowedAuthMethods: allowedAuthMethods,
                mfaPolicy: mfaPolicy,
                rbacEmailImplicitRoleAssignments: rbacEmailImplicitRoleAssignments,
                mfaMethods: mfaMethods,
                allowedMfaMethods: allowedMfaMethods,
                oauthTenantJitProvisioning: oauthTenantJitProvisioning,
                allowedOauthTenants: allowedOauthTenants,
                claimedEmailDomains: claimedEmailDomains,
                firstPartyConnectedAppsAllowedType: firstPartyConnectedAppsAllowedType,
                allowedFirstPartyConnectedApps: allowedFirstPartyConnectedApps,
                thirdPartyConnectedAppsAllowedType: thirdPartyConnectedAppsAllowedType,
                allowedThirdPartyConnectedApps: allowedThirdPartyConnectedApps
            )
        )
    }
}
