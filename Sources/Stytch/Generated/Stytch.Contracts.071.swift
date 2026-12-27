import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.RecoveryCodes {
    public struct Rotate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.RecoveryCodes {
    public var rotate: Stytch.Path.B2b.RecoveryCodes.Rotate { .init(contract: contract) }
}

extension Stytch.Path.B2b.RecoveryCodes.Rotate {
    public func create(organizationId: String, memberId: String) async throws(Stytch.Failure) -> Stytch.B2BRecoveryCodesRotateResponse {
        try await self.contract.b2b.recoveryCodes.rotate.create(StytchContracts1.B2b.RecoveryCodes.Rotate.Request.Create(organizationId: organizationId, memberId: memberId))
    }
}
