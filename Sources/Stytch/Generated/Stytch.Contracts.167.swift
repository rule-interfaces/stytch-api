public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Sessions {
    public struct Attest: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Sessions {
    public var attest: Stytch.Path.Sessions.Attest { .init(contract: contract) }
}

extension Stytch.Path.Sessions.Attest {
    public func create(
        profileId: String,
        token: String,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.SessionAttestResponse {
        try await self.contract.sessions.attest.create(
            StytchContracts2.Sessions.Attest.Request.Create(
                profileId: profileId,
                token: token,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                telemetryId: telemetryId
            )
        )
    }
}
