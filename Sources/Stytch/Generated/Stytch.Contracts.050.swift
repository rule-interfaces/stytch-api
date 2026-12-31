public import Stytch_Types

extension Stytch.Path.B2b.Idp {
    public struct Oauth: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Idp {
    public var oauth: Stytch.Path.B2b.Idp.Oauth { .init(contract: contract) }
}
