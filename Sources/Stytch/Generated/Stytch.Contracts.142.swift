import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b {
    public struct RecoveryCodesStep: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Stytch.Path.B2b {
    public func recoveryCodes(_ organizationId: String, _ memberId: String) -> Stytch.Path.B2b.RecoveryCodesStep { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}

extension Stytch.Path.B2b.RecoveryCodesStep {
    public func get() async throws(Stytch.Failure) -> Stytch.B2BRecoveryCodesGetResponse {
        try await self.contract.b2b.recoveryCodes.get(organizationId: self.organizationId, memberId: self.memberId)
    }
}
