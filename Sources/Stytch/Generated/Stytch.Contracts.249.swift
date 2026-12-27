public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.User {
    public struct ConnectedApp: Sendable {
        package let contract: StytchContracts.API
        package let userId: String
        package let connectedAppId: String
    }
}

extension Stytch.Path.User {
    public func connectedApp(_ connectedAppId: String) -> Stytch.Path.User.ConnectedApp { .init(contract: contract, userId: userId, connectedAppId: connectedAppId) }
}

extension Stytch.Path.User.ConnectedApp {
    public func revoke(_ request: JSON) async throws(Stytch.Failure) -> Stytch.UserRevokeResponse {
        try await self.contract.users.connectedApps.revoke(userId: self.userId, connectedAppId: self.connectedAppId, request)
    }
}
