public import Stytch_Types

extension Stytch.Path.B2b.MagicLinks.Email {
    public struct Discovery: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.MagicLinks.Email {
    public var discovery: Stytch.Path.B2b.MagicLinks.Email.Discovery { .init(contract: contract) }
}
