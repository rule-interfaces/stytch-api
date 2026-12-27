public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Passwords.Email.Reset {
    public struct Start: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords.Email.Reset {
    public var start: Stytch.Path.B2b.Passwords.Email.Reset.Start { .init(contract: contract) }
}

extension Stytch.Path.B2b.Passwords.Email.Reset.Start {
    public func create(
        organizationId: String,
        emailAddress: String,
        resetPasswordRedirectUrl: String? = nil,
        resetPasswordExpirationMinutes: Int32? = nil,
        codeChallenge: String? = nil,
        loginRedirectUrl: String? = nil,
        locale: StytchContracts1.B2b.Passwords.Email.Reset.Start.Request.Create.Locale? = nil,
        resetPasswordTemplateId: String? = nil,
        verifyEmailTemplateId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BPasswordsEmailResetStartResponse {
        try await self.contract.b2b.passwords.email.reset.start.create(
            StytchContracts1.B2b.Passwords.Email.Reset.Start.Request.Create(
                organizationId: organizationId,
                emailAddress: emailAddress,
                resetPasswordRedirectUrl: resetPasswordRedirectUrl,
                resetPasswordExpirationMinutes: resetPasswordExpirationMinutes,
                codeChallenge: codeChallenge,
                loginRedirectUrl: loginRedirectUrl,
                locale: locale,
                resetPasswordTemplateId: resetPasswordTemplateId,
                verifyEmailTemplateId: verifyEmailTemplateId
            )
        )
    }
}
