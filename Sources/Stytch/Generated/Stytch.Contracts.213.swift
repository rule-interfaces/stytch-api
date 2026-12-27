public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Passwords.Email.Reset {
    public struct Start: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Passwords.Email.Reset {
    public var start: Stytch.Path.Passwords.Email.Reset.Start { .init(contract: contract) }
}

extension Stytch.Path.Passwords.Email.Reset.Start {
    public func create(
        email: String,
        resetPasswordRedirectUrl: String? = nil,
        resetPasswordExpirationMinutes: Int32? = nil,
        codeChallenge: String? = nil,
        attributes: Stytch.Attributes? = nil,
        loginRedirectUrl: String? = nil,
        locale: StytchContracts2.Passwords.Email.Reset.Start.Request.Create.Locale? = nil,
        resetPasswordTemplateId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.PasswordsEmailResetStartResponse {
        try await self.contract.passwords.email.reset.start.create(
            StytchContracts2.Passwords.Email.Reset.Start.Request.Create(
                email: email,
                resetPasswordRedirectUrl: resetPasswordRedirectUrl,
                resetPasswordExpirationMinutes: resetPasswordExpirationMinutes,
                codeChallenge: codeChallenge,
                attributes: attributes,
                loginRedirectUrl: loginRedirectUrl,
                locale: locale,
                resetPasswordTemplateId: resetPasswordTemplateId
            )
        )
    }
}
