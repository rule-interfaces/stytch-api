public import Stytch_Types

extension Stytch.Path {
    public struct Oauth: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var oauth: Stytch.Path.Oauth { .init(contract: contract) }
}
