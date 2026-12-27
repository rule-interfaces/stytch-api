public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Otps.Email.Discovery {
    public struct Send: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Otps.Email.Discovery {
    public var send: Stytch.Path.B2b.Otps.Email.Discovery.Send { .init(contract: contract) }
}

extension Stytch.Path.B2b.Otps.Email.Discovery.Send {
    public func create(
        emailAddress: String,
        loginTemplateId: String? = nil,
        locale: StytchContracts1.B2b.Otps.Email.Discovery.Send.Request.Create.Locale? = nil,
        discoveryExpirationMinutes: Int32? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BOTPEmailDiscoverySendResponse {
        try await self.contract.b2b.otps.email.discovery.send.create(
            StytchContracts1.B2b.Otps.Email.Discovery.Send.Request.Create(
                emailAddress: emailAddress,
                loginTemplateId: loginTemplateId,
                locale: locale,
                discoveryExpirationMinutes: discoveryExpirationMinutes
            )
        )
    }
}
