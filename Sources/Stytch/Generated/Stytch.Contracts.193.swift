import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.M2m.Clients {
    public struct Search: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.M2m.Clients {
    public var search: Stytch.Path.M2m.Clients.Search { .init(contract: contract) }
}

extension Stytch.Path.M2m.Clients.Search {
    public func create(cursor: String? = nil, limit: Int32? = nil, query: Stytch.M2MSearchQuery? = nil) async throws(Stytch.Failure) -> Stytch.M2MClientsSearchResponse {
        try await self.contract.m2m.clients.search.create(StytchContracts2.M2m.Clients.Search.Request.Create(cursor: cursor, limit: limit, query: query))
    }
}
