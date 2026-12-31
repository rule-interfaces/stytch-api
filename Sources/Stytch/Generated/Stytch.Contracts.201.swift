public import Stytch_Types

extension Stytch.Path.MagicLinks {
    public struct Email: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.MagicLinks {
    public var email: Stytch.Path.MagicLinks.Email { .init(contract: contract) }
}
