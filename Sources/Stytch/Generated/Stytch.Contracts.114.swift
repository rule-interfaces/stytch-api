public import Stytch_Types

extension Stytch.Path.B2b.Passwords {
    public struct Discovery: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords {
    public var discovery: Stytch.Path.B2b.Passwords.Discovery { .init(contract: contract) }
}
