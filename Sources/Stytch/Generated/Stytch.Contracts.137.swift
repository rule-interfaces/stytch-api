import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sso.External.Item {
    public struct Connection: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Sso.External.Item {
    public func connection(_ connectionId: String) -> Stytch.Path.B2b.Sso.External.Item.Connection { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}

extension Stytch.Path.B2b.Sso.External.Item.Connection {
    public func update(
        displayName: String? = nil,
        externalConnectionImplicitRoleAssignments: [Stytch.ConnectionImplicitRoleAssignment]? = nil,
        externalGroupImplicitRoleAssignments: [Stytch.GroupImplicitRoleAssignment]? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.SSOExternalUpdateConnectionResponse {
        try await self.contract.b2b.sso.external.connections.update(
            organizationId: self.organizationId,
            connectionId: self.connectionId,
            StytchContracts1.B2b.Sso.External.Connections.Request.UpdateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Sso.External.Connections.Request.Update(
                displayName: displayName,
                externalConnectionImplicitRoleAssignments: externalConnectionImplicitRoleAssignments,
                externalGroupImplicitRoleAssignments: externalGroupImplicitRoleAssignments
            )
        )
    }
}
