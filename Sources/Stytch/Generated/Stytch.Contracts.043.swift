import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders {
    public struct Google: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders {
    public var google: Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Google { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Google {
    public func get(includeRefreshToken: Bool? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersOAuthProvidersGoogleResponse {
        try await self.contract.b2b.organizations.members.oauthProviders.google.get(
            organizationId: self.organizationId,
            memberId: self.memberId,
            StytchContracts1.B2b.Organizations.Members.OauthProviders.Google.Request.GetQuery(includeRefreshToken: includeRefreshToken)
        )
    }
}
