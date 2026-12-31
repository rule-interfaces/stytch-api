public import Stytch_Types

extension Stytch.Path.B2b {
    public struct MagicLinks: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var magicLinks: Stytch.Path.B2b.MagicLinks { .init(contract: contract) }
}
