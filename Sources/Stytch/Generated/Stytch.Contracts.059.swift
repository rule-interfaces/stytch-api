public import JSON
import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sessions {
    public struct Migrate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Sessions {
    public var migrate: Stytch.Path.B2b.Sessions.Migrate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Sessions.Migrate {
    public func create(
        sessionToken: String,
        organizationId: String,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BSessionMigrateResponse {
        try await self.contract.b2b.sessions.migrate.create(
            StytchContracts1.B2b.Sessions.Migrate.Request.Create(
                sessionToken: sessionToken,
                organizationId: organizationId,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims
            )
        )
    }
}
