public import Stytch_Types

extension Stytch.Path.B2b.Passwords {
    public struct Email: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords {
    public var email: Stytch.Path.B2b.Passwords.Email { .init(contract: contract) }
}
