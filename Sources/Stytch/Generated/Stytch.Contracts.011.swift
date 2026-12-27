public import Stytch_Types

extension Stytch.Path {
    public struct B2b: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var b2b: Stytch.Path.B2b { .init(contract: contract) }
}
