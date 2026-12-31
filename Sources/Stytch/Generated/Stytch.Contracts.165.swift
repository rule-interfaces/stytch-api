public import Stytch_Types

extension Stytch.Path.Sessions {
    public struct Jwks: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Sessions {
    public var jwks: Stytch.Path.Sessions.Jwks { .init(contract: contract) }
}
