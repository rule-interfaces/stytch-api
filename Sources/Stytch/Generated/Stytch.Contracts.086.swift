public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.MagicLinks.Email.Discovery {
    public struct Send: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.MagicLinks.Email.Discovery {
    public var send: Stytch.Path.B2b.MagicLinks.Email.Discovery.Send { .init(contract: contract) }
}

extension Stytch.Path.B2b.MagicLinks.Email.Discovery.Send {
    public func create(
        emailAddress: String,
        discoveryRedirectUrl: String? = nil,
        pkceCodeChallenge: String? = nil,
        loginTemplateId: String? = nil,
        locale: StytchContracts1.B2b.MagicLinks.Email.Discovery.Send.Request.Create.Locale? = nil,
        discoveryExpirationMinutes: Int32? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BMagicLinksEmailDiscoverySendResponse {
        try await self.contract.b2b.magicLinks.email.discovery.send.create(
            StytchContracts1.B2b.MagicLinks.Email.Discovery.Send.Request.Create(
                emailAddress: emailAddress,
                discoveryRedirectUrl: discoveryRedirectUrl,
                pkceCodeChallenge: pkceCodeChallenge,
                loginTemplateId: loginTemplateId,
                locale: locale,
                discoveryExpirationMinutes: discoveryExpirationMinutes
            )
        )
    }
}
