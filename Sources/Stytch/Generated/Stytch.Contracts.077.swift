public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Discovery.IntermediateSessions {
    public struct Exchange: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Discovery.IntermediateSessions {
    public var exchange: Stytch.Path.B2b.Discovery.IntermediateSessions.Exchange { .init(contract: contract) }
}

extension Stytch.Path.B2b.Discovery.IntermediateSessions.Exchange {
    public func create(
        intermediateSessionToken: String,
        organizationId: String,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        locale: StytchContracts1.B2b.Discovery.IntermediateSessions.Exchange.Request.Create.Locale? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.DiscoveryIntermediateSessionsExchangeResponse {
        try await self.contract.b2b.discovery.intermediateSessions.exchange.create(
            StytchContracts1.B2b.Discovery.IntermediateSessions.Exchange.Request.Create(
                intermediateSessionToken: intermediateSessionToken,
                organizationId: organizationId,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                locale: locale,
                telemetryId: telemetryId
            )
        )
    }
}
