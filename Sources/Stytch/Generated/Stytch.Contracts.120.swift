public import Stytch_Types

extension Stytch.Path.B2b {
    public struct Sso: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var sso: Stytch.Path.B2b.Sso { .init(contract: contract) }
}
