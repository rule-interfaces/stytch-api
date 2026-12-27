import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations {
    public struct Search: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Organizations {
    public var search: Stytch.Path.B2b.Organizations.Search { .init(contract: contract) }
}

extension Stytch.Path.B2b.Organizations.Search {
    public func create(cursor: String? = nil, limit: Int32? = nil, query: Stytch.SearchQuery? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationSearchResponse {
        try await self.contract.b2b.organizations.search.create(StytchContracts1.B2b.Organizations.Search.Request.Create(cursor: cursor, limit: limit, query: query))
    }
}
