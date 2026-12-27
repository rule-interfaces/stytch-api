public import Stytch_Types

extension Stytch.Path {
    public struct Rbac: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var rbac: Stytch.Path.Rbac { .init(contract: contract) }
}
