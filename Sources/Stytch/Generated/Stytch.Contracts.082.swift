public import Stytch_Types

extension Stytch.Path.B2b.MagicLinks {
    public struct Email: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.MagicLinks {
    public var email: Stytch.Path.B2b.MagicLinks.Email { .init(contract: contract) }
}
