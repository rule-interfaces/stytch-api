import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders {
    public struct Github: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders {
    public var github: Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Github { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Github {
    public func get(includeRefreshToken: Bool? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersOAuthProvidersGithubResponse {
        try await self.contract.b2b.organizations.members.oauthProviders.github.get(
            organizationId: self.organizationId,
            memberId: self.memberId,
            StytchContracts1.B2b.Organizations.Members.OauthProviders.Github.Request.GetQuery(includeRefreshToken: includeRefreshToken)
        )
    }
}
