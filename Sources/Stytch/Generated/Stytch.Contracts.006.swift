public import Stytch_Types

extension Stytch.Path.ConnectedApps.Client {
    public struct Secrets: Sendable {
        package let contract: StytchContracts.API
        package let clientId: String
    }
}

extension Stytch.Path.ConnectedApps.Client {
    public var secrets: Stytch.Path.ConnectedApps.Client.Secrets { .init(contract: contract, clientId: clientId) }
}
