public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.MagicLinks.Email {
    public struct LoginOrSignup: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.MagicLinks.Email {
    public var loginOrSignup: Stytch.Path.B2b.MagicLinks.Email.LoginOrSignup { .init(contract: contract) }
}

extension Stytch.Path.B2b.MagicLinks.Email.LoginOrSignup {
    public func create(
        organizationId: String,
        emailAddress: String,
        loginRedirectUrl: String? = nil,
        signupRedirectUrl: String? = nil,
        pkceCodeChallenge: String? = nil,
        loginTemplateId: String? = nil,
        signupTemplateId: String? = nil,
        locale: StytchContracts1.B2b.MagicLinks.Email.LoginOrSignup.Request.Create.Locale? = nil,
        loginExpirationMinutes: Int32? = nil,
        signupExpirationMinutes: Int32? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BMagicLinksEmailLoginOrSignupResponse {
        try await self.contract.b2b.magicLinks.email.loginOrSignup.create(
            StytchContracts1.B2b.MagicLinks.Email.LoginOrSignup.Request.Create(
                organizationId: organizationId,
                emailAddress: emailAddress,
                loginRedirectUrl: loginRedirectUrl,
                signupRedirectUrl: signupRedirectUrl,
                pkceCodeChallenge: pkceCodeChallenge,
                loginTemplateId: loginTemplateId,
                signupTemplateId: signupTemplateId,
                locale: locale,
                loginExpirationMinutes: loginExpirationMinutes,
                signupExpirationMinutes: signupExpirationMinutes
            )
        )
    }
}
