public import Stytch_Types

extension Stytch.Path.Passwords {
    public struct Session: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Passwords {
    public var session: Stytch.Path.Passwords.Session { .init(contract: contract) }
}
