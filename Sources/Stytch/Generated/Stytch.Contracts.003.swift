public import Stytch_Types

extension Stytch.Path {
    public struct ConnectedApps: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var connectedApps: Stytch.Path.ConnectedApps { .init(contract: contract) }
}
