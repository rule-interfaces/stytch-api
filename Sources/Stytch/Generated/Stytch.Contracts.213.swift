public import Stytch_Types

extension Stytch.Path.Passwords {
    public struct ExistingPassword: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Passwords {
    public var existingPassword: Stytch.Path.Passwords.ExistingPassword { .init(contract: contract) }
}
