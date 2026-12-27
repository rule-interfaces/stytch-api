public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Sessions {
    public struct Migrate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Sessions {
    public var migrate: Stytch.Path.Sessions.Migrate { .init(contract: contract) }
}

extension Stytch.Path.Sessions.Migrate {
    public func create(
        sessionToken: String,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.SessionMigrateResponse {
        try await self.contract.sessions.migrate.create(
            StytchContracts2.Sessions.Migrate.Request.Create(
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                telemetryId: telemetryId
            )
        )
    }
}
