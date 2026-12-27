import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Members {
    public struct Dangerously: Sendable {
        package let contract: StytchContracts.API
        package let memberId: String
    }
}

extension Stytch.Path.B2b.Organizations.Members {
    public func dangerously(_ memberId: String) -> Stytch.Path.B2b.Organizations.Members.Dangerously { .init(contract: contract, memberId: memberId) }
}

extension Stytch.Path.B2b.Organizations.Members.Dangerously {
    public func get(includeDeleted: Bool? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersGetResponse {
        try await self.contract.b2b.organizations.members.dangerouslyGet.get(
            memberId: self.memberId,
            StytchContracts1.B2b.Organizations.Members.DangerouslyGet.Request.GetQuery(includeDeleted: includeDeleted)
        )
    }
}
