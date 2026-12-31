import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.User {
    public struct ConnectedApps: Sendable {
        package let contract: StytchContracts.API
        package let userId: String
    }
}

extension Stytch.Path.User {
    public var connectedApps: Stytch.Path.User.ConnectedApps { .init(contract: contract, userId: userId) }
}

extension Stytch.Path.User.ConnectedApps {
    public func get() async throws(Stytch.Failure) -> Stytch.UserConnectedAppsResponse { try await self.contract.users.connectedApps.get(userId: self.userId) }
}
