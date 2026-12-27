public import Stytch_Types

extension Stytch.Path {
    public struct Idp: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var idp: Stytch.Path.Idp { .init(contract: contract) }
}
