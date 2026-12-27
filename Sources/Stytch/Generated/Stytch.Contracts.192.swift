public import Stytch_Types

extension Stytch.Path {
    public struct M2m: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var m2m: Stytch.Path.M2m { .init(contract: contract) }
}
