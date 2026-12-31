public import Stytch_Contracts_1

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
        cursor: String? = nil,
        limit: Int32? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionGetGroupsResponse {
        try await self.contract.b2b.scim.connection.groups(
            organizationId: self.organizationId,
            connectionId: self.connectionId,
            StytchContracts1.B2b.Scim.Connection.Request.GroupsQuery(cursor: cursor, limit: limit),
            StytchContracts1.B2b.Scim.Connection.Request.GroupsHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }

    public func update(
        displayName: String? = nil,
        identityProvider: StytchContracts1.B2b.Scim.Connection.Request.Update.IdentityProvider? = nil,
        scimGroupImplicitRoleAssignments: [Stytch.SCIMGroupImplicitRoleAssignments]? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionUpdateResponse {
        try await self.contract.b2b.scim.connection.update(
            organizationId: self.organizationId,
            connectionId: self.connectionId,
            StytchContracts1.B2b.Scim.Connection.Request.UpdateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Scim.Connection.Request.Update(displayName: displayName, identityProvider: identityProvider, scimGroupImplicitRoleAssignments: scimGroupImplicitRoleAssignments)
        )
    }

    public func delete(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionDeleteResponse {
        try await self.contract.b2b.scim.connection.delete(
            organizationId: self.organizationId,
            connectionId: self.connectionId,
            StytchContracts1.B2b.Scim.Connection.Request.DeleteHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }
}
