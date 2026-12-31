public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Totps {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Totps {
    public var authenticate: Stytch.Path.Totps.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.Totps.Authenticate {
    public func create(
        userId: String,
        totpCode: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.TOTPAuthenticateResponse {
        try await self.contract.totps.authenticate.create(
            StytchContracts2.Totps.Authenticate.Request.Create(
                userId: userId,
                totpCode: totpCode,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                telemetryId: telemetryId
            )
        )
    }
}
