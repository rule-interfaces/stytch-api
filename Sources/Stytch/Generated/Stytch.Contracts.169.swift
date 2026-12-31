import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Rbac {
    public struct Policy: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Rbac {
    public var policy: Stytch.Path.Rbac.Policy { .init(contract: contract) }
}

extension Stytch.Path.Rbac.Policy {
    public func get() async throws(Stytch.Failure) -> Stytch.ConsumerRBACPolicyResponse { try await self.contract.rbac.policy.get() }
}
