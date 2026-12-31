import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Users {
    public struct Search: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Users {
    public var search: Stytch.Path.Users.Search { .init(contract: contract) }
}

extension Stytch.Path.Users.Search {
    public func create(cursor: String? = nil, limit: Int32? = nil, query: Stytch.SearchUsersQuery? = nil) async throws(Stytch.Failure) -> Stytch.UserSearchResponse {
        try await self.contract.users.search.create(StytchContracts2.Users.Search.Request.Create(cursor: cursor, limit: limit, query: query))
    }
}
