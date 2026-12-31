public import Stytch_Types

extension Stytch.Path.B2b {
    public struct Passwords: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var passwords: Stytch.Path.B2b.Passwords { .init(contract: contract) }
}
