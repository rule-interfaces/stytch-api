public import Stytch_Types

extension Stytch.Path.B2b.Sso {
    public struct External: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Sso {
    public var external: Stytch.Path.B2b.Sso.External { .init(contract: contract) }
}
