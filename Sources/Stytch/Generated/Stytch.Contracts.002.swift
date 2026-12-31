public import Stytch_Types

extension Stytch {
    public struct Path: Sendable {
        package let contract: StytchContracts.API

        public init(_ api: StytchContracts.API) { contract = api }
    }
}

extension Stytch.Path {
    public struct ConnectedApps: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var connectedApps: Stytch.Path.ConnectedApps { .init(contract: contract) }
}
