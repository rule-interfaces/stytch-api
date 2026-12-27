public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Members {
    public struct Search: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Organizations.Members {
    public var search: Stytch.Path.B2b.Organizations.Members.Search { .init(contract: contract) }
}

extension Stytch.Path.B2b.Organizations.Members.Search {
    public func create(
        _ headers: StytchContracts1.B2b.Organizations.Members.Search.Request.CreateHeaders,
        _ request: StytchContracts1.B2b.Organizations.Members.Search.Request.Create
    ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersSearchResponse {
        try await self.contract.b2b.organizations.members.search.create(headers, request)
    }
}
