public import Stytch_Types

extension Stytch.Path {
    public struct Debug: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var debug: Stytch.Path.Debug { .init(contract: contract) }
}
