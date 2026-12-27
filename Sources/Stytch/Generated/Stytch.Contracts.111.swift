public import Stytch_Types

extension Stytch.Path.B2b.Passwords {
    public struct Session: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords {
    public var session: Stytch.Path.B2b.Passwords.Session { .init(contract: contract) }
}
