public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item {
    public struct Members: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item {
    public var members: Stytch.Path.B2b.Organizations.Item.Members { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Organizations.Item.Members {
    public func create(
        _ headers: StytchContracts1.B2b.Organizations.Members.Request.CreateHeaders,
        _ request: StytchContracts1.B2b.Organizations.Members.Request.Create
    ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersCreateResponse {
        try await self.contract.b2b.organizations.members.create(organizationId: self.organizationId, headers, request)
    }
}
