import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item {
    public struct Member: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item {
    public var member: Stytch.Path.B2b.Organizations.Item.Member { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Organizations.Item.Member {
    public func get(memberId: String? = nil, emailAddress: String? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersGetResponse {
        try await self.contract.b2b.organizations.member.get(
            organizationId: self.organizationId,
            StytchContracts1.B2b.Organizations.Member.Request.GetQuery(memberId: memberId, emailAddress: emailAddress)
        )
    }
}
