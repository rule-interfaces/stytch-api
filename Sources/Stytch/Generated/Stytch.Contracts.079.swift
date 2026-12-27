public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Discovery.Organizations {
    public struct Create: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Discovery.Organizations {
    public var create: Stytch.Path.B2b.Discovery.Organizations.Create { .init(contract: contract) }
}

extension Stytch.Path.B2b.Discovery.Organizations.Create {
    public func create(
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
    ) async throws(Stytch.Failure) -> Stytch.DiscoveryOrganizationsCreateResponse {
        try await self.contract.b2b.discovery.organizations.create.create(
            StytchContracts1.B2b.Discovery.Organizations.Create.Request.Create(
                intermediateSessionToken: intermediateSessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                organizationName: organizationName,
                organizationSlug: organizationSlug,
                organizationExternalId: organizationExternalId,
                organizationLogoUrl: organizationLogoUrl,
                trustedMetadata: trustedMetadata,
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
                firstPartyConnectedAppsAllowedType: firstPartyConnectedAppsAllowedType,
                allowedFirstPartyConnectedApps: allowedFirstPartyConnectedApps,
                thirdPartyConnectedAppsAllowedType: thirdPartyConnectedAppsAllowedType,
                allowedThirdPartyConnectedApps: allowedThirdPartyConnectedApps,
                telemetryId: telemetryId
            )
        )
    }
}
