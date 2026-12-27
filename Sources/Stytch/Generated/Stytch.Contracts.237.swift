public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Totps {
    public struct Recover: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Totps {
    public var recover: Stytch.Path.Totps.Recover { .init(contract: contract) }
}

extension Stytch.Path.Totps.Recover {
    public func create(
        userId: String,
        recoveryCode: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.TOTPRecoverResponse {
        try await self.contract.totps.recover.create(
            StytchContracts2.Totps.Recover.Request.Create(
                userId: userId,
                recoveryCode: recoveryCode,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                telemetryId: telemetryId
            )
        )
    }
}
