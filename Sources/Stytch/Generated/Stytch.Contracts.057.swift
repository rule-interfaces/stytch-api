public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sessions {
    public struct Exchange: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Sessions {
    public var exchange: Stytch.Path.B2b.Sessions.Exchange { .init(contract: contract) }
}

extension Stytch.Path.B2b.Sessions.Exchange {
    public func create(
        organizationId: String,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        locale: StytchContracts1.B2b.Sessions.Exchange.Request.Create.Locale? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BSessionExchangeResponse {
        try await self.contract.b2b.sessions.exchange.create(
            StytchContracts1.B2b.Sessions.Exchange.Request.Create(
                organizationId: organizationId,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                locale: locale,
                telemetryId: telemetryId
            )
        )
    }
}
