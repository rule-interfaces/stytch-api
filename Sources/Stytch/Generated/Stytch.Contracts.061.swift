public import Stytch_Types

extension Stytch.Path.B2b.Sessions {
    public struct Jwks: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Sessions {
    public var jwks: Stytch.Path.B2b.Sessions.Jwks { .init(contract: contract) }
}
