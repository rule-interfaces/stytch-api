import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item {
    public struct ConnectedApp: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectedAppId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item {
    public func connectedApp(_ connectedAppId: String) -> Stytch.Path.B2b.Organizations.Item.ConnectedApp { .init(contract: contract, organizationId: organizationId, connectedAppId: connectedAppId) }
}

extension Stytch.Path.B2b.Organizations.Item.ConnectedApp {
    public func get(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationGetConnectedAppResponse {
        try await self.contract.b2b.organizations.connectedApps.get(
            organizationId: self.organizationId,
            connectedAppId: self.connectedAppId,
            StytchContracts1.B2b.Organizations.ConnectedApps.Request.GetOrganizationIdConnectedAppIdHeaders(
                xStytchMemberSession: xStytchMemberSession,
                xStytchMemberSessionJwt: xStytchMemberSessionJwt
            )
        )
    }
}
