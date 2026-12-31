import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders {
    public struct Hubspot: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders {
    public var hubspot: Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Hubspot { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Hubspot {
    public func get(includeRefreshToken: Bool? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersOAuthProvidersHubspotResponse {
        try await self.contract.b2b.organizations.members.oauthProviders.hubspot.get(
            organizationId: self.organizationId,
            memberId: self.memberId,
            StytchContracts1.B2b.Organizations.Members.OauthProviders.Hubspot.Request.GetQuery(includeRefreshToken: includeRefreshToken)
        )
    }
}
