import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Totps {
    public struct RecoveryCodes: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Totps {
    public var recoveryCodes: Stytch.Path.Totps.RecoveryCodes { .init(contract: contract) }
}

extension Stytch.Path.Totps.RecoveryCodes {
    public func create(userId: String) async throws(Stytch.Failure) -> Stytch.TOTPRecoveryCodesResponse {
        try await self.contract.totps.recoveryCodes.create(StytchContracts2.Totps.RecoveryCodes.Request.Create(userId: userId))
    }
}
