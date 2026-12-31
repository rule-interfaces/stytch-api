public import JSON
import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.RecoveryCodes {
    public struct Recover: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.RecoveryCodes {
    public var recover: Stytch.Path.B2b.RecoveryCodes.Recover { .init(contract: contract) }
}

extension Stytch.Path.B2b.RecoveryCodes.Recover {
    public func create(
        organizationId: String,
        memberId: String,
        recoveryCode: String,
        intermediateSessionToken: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BRecoveryCodesRecoverResponse {
        try await self.contract.b2b.recoveryCodes.recover.create(
            StytchContracts1.B2b.RecoveryCodes.Recover.Request.Create(
                organizationId: organizationId,
                memberId: memberId,
                recoveryCode: recoveryCode,
                intermediateSessionToken: intermediateSessionToken,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                telemetryId: telemetryId
            )
        )
    }
}
