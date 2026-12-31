public import Stytch_Types

extension Stytch.Path.B2b.Passwords {
    public struct ExistingPassword: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords {
    public var existingPassword: Stytch.Path.B2b.Passwords.ExistingPassword { .init(contract: contract) }
}
