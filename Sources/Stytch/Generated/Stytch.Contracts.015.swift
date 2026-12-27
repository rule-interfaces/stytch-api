public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Scim.Item {
    public struct ConnectionStep: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Scim.Item {
    public func connection(_ connectionId: String) -> Stytch.Path.B2b.Scim.Item.ConnectionStep { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}

extension Stytch.Path.B2b.Scim.Item.ConnectionStep {
    public func groups(
        _ query: StytchContracts1.B2b.Scim.Connection.Request.GroupsQuery,
        _ headers: StytchContracts1.B2b.Scim.Connection.Request.GroupsHeaders
    ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionGetGroupsResponse {
        try await self.contract.b2b.scim.connection.groups(organizationId: self.organizationId, connectionId: self.connectionId, query, headers)
    }

    public func update(
        _ headers: StytchContracts1.B2b.Scim.Connection.Request.UpdateHeaders,
        _ request: StytchContracts1.B2b.Scim.Connection.Request.Update
    ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionUpdateResponse {
        try await self.contract.b2b.scim.connection.update(organizationId: self.organizationId, connectionId: self.connectionId, headers, request)
    }

    public func delete(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionDeleteResponse {
        try await self.contract.b2b.scim.connection.delete(
            organizationId: self.organizationId,
            connectionId: self.connectionId,
            StytchContracts1.B2b.Scim.Connection.Request.DeleteHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }
}
