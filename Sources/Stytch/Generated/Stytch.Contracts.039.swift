import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.MemberStep {
    public struct OidcProviders: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep {
    public var oidcProviders: Stytch.Path.B2b.Organizations.Item.MemberStep.OidcProviders { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OidcProviders {
    public func get(includeRefreshToken: Bool? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersOIDCProvidersResponse {
        try await self.contract.b2b.organizations.members.oidcProviders.get(
            organizationId: self.organizationId,
            memberId: self.memberId,
            StytchContracts1.B2b.Organizations.Members.OidcProviders.Request.GetQuery(includeRefreshToken: includeRefreshToken)
        )
    }
}
