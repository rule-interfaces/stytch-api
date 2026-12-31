public import Stytch_Types

extension Stytch.Path.B2b.Sso {
    public struct Saml: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Sso {
    public var saml: Stytch.Path.B2b.Sso.Saml { .init(contract: contract) }
}
