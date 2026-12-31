public import Stytch_Types

extension Stytch.Path.B2b.Rbac {
    public struct Organizations: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Rbac {
    public var organizations: Stytch.Path.B2b.Rbac.Organizations { .init(contract: contract) }
}
