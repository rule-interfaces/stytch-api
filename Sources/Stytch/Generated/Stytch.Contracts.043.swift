public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.MemberStep {
    public struct OauthProviders: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep {
    public var oauthProviders: Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}
