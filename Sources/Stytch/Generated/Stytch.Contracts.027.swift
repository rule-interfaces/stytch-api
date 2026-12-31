import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item {
    public struct ConnectedApps: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item {
    public var connectedApps: Stytch.Path.B2b.Organizations.Item.ConnectedApps { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Organizations.Item.ConnectedApps {
    public func get(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationConnectedAppsResponse {
        try await self.contract.b2b.organizations.connectedApps.get(
            organizationId: self.organizationId,
            StytchContracts1.B2b.Organizations.ConnectedApps.Request.GetOrganizationIdHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }
}
