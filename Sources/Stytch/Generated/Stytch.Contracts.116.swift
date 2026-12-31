public import Stytch_Types

extension Stytch.Path.B2b.Passwords.Discovery {
    public struct Email: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords.Discovery {
    public var email: Stytch.Path.B2b.Passwords.Discovery.Email { .init(contract: contract) }
}
