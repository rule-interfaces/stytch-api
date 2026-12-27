public import Stytch_Types

extension Stytch.Path.Passwords {
    public struct Email: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Passwords {
    public var email: Stytch.Path.Passwords.Email { .init(contract: contract) }
}
