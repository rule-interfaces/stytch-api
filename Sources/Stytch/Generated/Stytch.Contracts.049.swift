public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.MemberStep {
    public struct ConnectedApp: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
        package let connectedAppId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep {
    public func connectedApp(_ connectedAppId: String) -> Stytch.Path.B2b.Organizations.Item.MemberStep.ConnectedApp {
        .init(contract: contract, organizationId: organizationId, memberId: memberId, connectedAppId: connectedAppId)
    }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.ConnectedApp {
    public func revoke(
        _ headers: StytchContracts1.B2b.Organizations.Members.ConnectedApps.Request.RevokeHeaders,
        _ request: JSON
    ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersConnectedAppsRevokeResponse {
        try await self.contract.b2b.organizations.members.connectedApps.revoke(organizationId: self.organizationId, memberId: self.memberId, connectedAppId: self.connectedAppId, headers, request)
    }
}
