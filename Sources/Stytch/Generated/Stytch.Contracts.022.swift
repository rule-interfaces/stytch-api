import Stytch_Contracts_1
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
        organizationIds: [String],
        cursor: String? = nil,
        limit: Int32? = nil,
        query: Stytch.SearchQuery? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersSearchResponse {
        try await self.contract.b2b.organizations.members.search.create(
            StytchContracts1.B2b.Organizations.Members.Search.Request.CreateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Organizations.Members.Search.Request.Create(organizationIds: organizationIds, cursor: cursor, limit: limit, query: query)
        )
    }
}
