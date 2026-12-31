public import Stytch_Types

extension Stytch.Path.B2b {
    public struct Oauth: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var oauth: Stytch.Path.B2b.Oauth { .init(contract: contract) }
}
