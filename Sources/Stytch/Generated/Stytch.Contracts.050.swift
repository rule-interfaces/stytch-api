public import Stytch_Types

extension Stytch.Path.B2b {
    public struct Idp: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var idp: Stytch.Path.B2b.Idp { .init(contract: contract) }
}
