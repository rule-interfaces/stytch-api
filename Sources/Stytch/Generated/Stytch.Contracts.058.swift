public import JSON
import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sessions {
    public struct Attest: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Sessions {
    public var attest: Stytch.Path.B2b.Sessions.Attest { .init(contract: contract) }
}

extension Stytch.Path.B2b.Sessions.Attest {
    public func create(
        profileId: String,
        token: String,
        organizationId: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BSessionAttestResponse {
        try await self.contract.b2b.sessions.attest.create(
            StytchContracts1.B2b.Sessions.Attest.Request.Create(
                profileId: profileId,
                token: token,
                organizationId: organizationId,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                telemetryId: telemetryId
            )
        )
    }
}
