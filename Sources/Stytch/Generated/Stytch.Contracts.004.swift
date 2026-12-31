import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.ConnectedApps.Clients {
    public struct Search: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.ConnectedApps.Clients {
    public var search: Stytch.Path.ConnectedApps.Clients.Search { .init(contract: contract) }
}

extension Stytch.Path.ConnectedApps.Clients.Search {
    public func create(cursor: String? = nil, limit: Int32? = nil) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsSearchResponse {
        try await self.contract.connectedApps.clients.search.create(StytchContracts1.ConnectedApps.Clients.Search.Request.Create(cursor: cursor, limit: limit))
    }
}
