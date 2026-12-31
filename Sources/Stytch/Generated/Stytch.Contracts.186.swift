public import Stytch_Types

extension Stytch.Path.Idp {
    public struct Oauth: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Idp {
    public var oauth: Stytch.Path.Idp.Oauth { .init(contract: contract) }
}
