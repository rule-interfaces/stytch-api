import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sso.External {
    public struct Item: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Sso.External {
    public func callAsFunction(_ organizationId: String) -> Stytch.Path.B2b.Sso.External.Item { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Sso.External.Item {
    public func create(
        externalOrganizationId: String,
        externalConnectionId: String,
        displayName: String? = nil,
        connectionImplicitRoleAssignments: [Stytch.SAMLConnectionImplicitRoleAssignment]? = nil,
        groupImplicitRoleAssignments: [Stytch.SAMLGroupImplicitRoleAssignment]? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.SSOExternalCreateConnectionResponse {
        try await self.contract.b2b.sso.external.create(
            organizationId: self.organizationId,
            StytchContracts1.B2b.Sso.External.Request.CreateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Sso.External.Request.Create(
                externalOrganizationId: externalOrganizationId,
                externalConnectionId: externalConnectionId,
                displayName: displayName,
                connectionImplicitRoleAssignments: connectionImplicitRoleAssignments,
                groupImplicitRoleAssignments: groupImplicitRoleAssignments
            )
        )
    }
}
