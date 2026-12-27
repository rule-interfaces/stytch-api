public import Stytch_Types

extension Stytch.Path.Users {
    public struct Oauth: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Users {
    public var oauth: Stytch.Path.Users.Oauth { .init(contract: contract) }
}
