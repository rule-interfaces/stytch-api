import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders {
    public struct Microsoft: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders {
    public var microsoft: Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Microsoft { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Microsoft {
    public func get(includeRefreshToken: Bool? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersOAuthProvidersMicrosoftResponse {
        try await self.contract.b2b.organizations.members.oauthProviders.microsoft.get(
            organizationId: self.organizationId,
            memberId: self.memberId,
            StytchContracts1.B2b.Organizations.Members.OauthProviders.Microsoft.Request.GetQuery(includeRefreshToken: includeRefreshToken)
        )
    }
}
