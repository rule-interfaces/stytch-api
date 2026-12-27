public import Stytch_Types

extension Stytch.Path.Users {
    public struct Emails: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Users {
    public var emails: Stytch.Path.Users.Emails { .init(contract: contract) }
}
