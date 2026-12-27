public import Stytch_Types

extension Stytch.Path.Users {
    public struct Passwords: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Users {
    public var passwords: Stytch.Path.Users.Passwords { .init(contract: contract) }
}
