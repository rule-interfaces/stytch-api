public import Stytch_Types

extension Stytch.Path.B2b.MagicLinks {
    public struct Discovery: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.MagicLinks {
    public var discovery: Stytch.Path.B2b.MagicLinks.Discovery { .init(contract: contract) }
}
