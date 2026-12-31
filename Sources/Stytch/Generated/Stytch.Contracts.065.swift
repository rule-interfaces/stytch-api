import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Rbac {
    public struct Policy: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Rbac {
    public var policy: Stytch.Path.B2b.Rbac.Policy { .init(contract: contract) }
}

extension Stytch.Path.B2b.Rbac.Policy {
    public func get() async throws(Stytch.Failure) -> Stytch.B2BRBACPolicyResponse { try await self.contract.b2b.rbac.policy.get() }
}
