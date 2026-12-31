public import JSON
public import Stytch_Contracts_1

extension Stytch.Path.B2b.Organizations {
    public struct Item: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Organizations {
    public func callAsFunction(_ organizationId: String) -> Stytch.Path.B2b.Organizations.Item { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Organizations.Item {
    public func get() async throws(Stytch.Failure) -> Stytch.OrganizationGetResponse { try await self.contract.b2b.organizations.get(organizationId: self.organizationId) }

    public func update(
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
        allowedThirdPartyConnectedApps: [String]? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.OrganizationUpdateResponse {
        try await self.contract.b2b.organizations.update(
            organizationId: self.organizationId,
            StytchContracts1.B2b.Organizations.Request.UpdateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Organizations.Request.Update(
                organizationName: organizationName,
                organizationSlug: organizationSlug,
                organizationLogoUrl: organizationLogoUrl,
                trustedMetadata: trustedMetadata,
                organizationExternalId: organizationExternalId,
                ssoDefaultConnectionId: ssoDefaultConnectionId,
                ssoJitProvisioning: ssoJitProvisioning,
                ssoJitProvisioningAllowedConnections: ssoJitProvisioningAllowedConnections,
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

    public func delete(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationDeleteResponse {
        try await self.contract.b2b.organizations.delete(
            organizationId: self.organizationId,
            StytchContracts1.B2b.Organizations.Request.DeleteHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }
}
