public import Stytch_Types

extension Stytch.Path.B2b.Sso {
    public struct Oidc: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Sso {
    public var oidc: Stytch.Path.B2b.Sso.Oidc { .init(contract: contract) }
}
