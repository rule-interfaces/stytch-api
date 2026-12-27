public import Stytch_Types

extension Stytch.Path.B2b {
    public struct Rbac: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var rbac: Stytch.Path.B2b.Rbac { .init(contract: contract) }
}
