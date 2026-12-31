import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders {
    public struct Slack: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders {
    public var slack: Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Slack { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Slack {
    public func get() async throws(Stytch.Failure) -> Stytch.OrganizationsMembersOAuthProvidersSlackResponse {
        try await self.contract.b2b.organizations.members.oauthProviders.slack.get(organizationId: self.organizationId, memberId: self.memberId)
    }
}
