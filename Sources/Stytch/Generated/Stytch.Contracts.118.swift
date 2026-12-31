import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Passwords.Discovery.Email.Reset {
    public struct Start: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords.Discovery.Email.Reset {
    public var start: Stytch.Path.B2b.Passwords.Discovery.Email.Reset.Start { .init(contract: contract) }
}

extension Stytch.Path.B2b.Passwords.Discovery.Email.Reset.Start {
    public func create(
        emailAddress: String,
        resetPasswordRedirectUrl: String? = nil,
        discoveryRedirectUrl: String? = nil,
        resetPasswordTemplateId: String? = nil,
        resetPasswordExpirationMinutes: Int32? = nil,
        pkceCodeChallenge: String? = nil,
        locale: String? = nil,
        verifyEmailTemplateId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BPasswordsDiscoveryEmailResetStartResponse {
        try await self.contract.b2b.passwords.discovery.email.reset.start.create(
            StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Start.Request.Create(
                emailAddress: emailAddress,
                resetPasswordRedirectUrl: resetPasswordRedirectUrl,
                discoveryRedirectUrl: discoveryRedirectUrl,
                resetPasswordTemplateId: resetPasswordTemplateId,
                resetPasswordExpirationMinutes: resetPasswordExpirationMinutes,
                pkceCodeChallenge: pkceCodeChallenge,
                locale: locale,
                verifyEmailTemplateId: verifyEmailTemplateId
            )
        )
    }
}
