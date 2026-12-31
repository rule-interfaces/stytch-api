public import Stytch_Types

extension Stytch.Path.B2b {
    public struct Scim: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var scim: Stytch.Path.B2b.Scim { .init(contract: contract) }
}
