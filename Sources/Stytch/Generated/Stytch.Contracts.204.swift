public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.MagicLinks.Email {
    public struct LoginOrCreate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.MagicLinks.Email {
    public var loginOrCreate: Stytch.Path.MagicLinks.Email.LoginOrCreate { .init(contract: contract) }
}

extension Stytch.Path.MagicLinks.Email.LoginOrCreate {
    public func create(
        email: String,
        loginMagicLinkUrl: String? = nil,
        signupMagicLinkUrl: String? = nil,
        loginExpirationMinutes: Int32? = nil,
        signupExpirationMinutes: Int32? = nil,
        loginTemplateId: String? = nil,
        signupTemplateId: String? = nil,
        attributes: Stytch.Attributes? = nil,
        createUserAsPending: Bool? = nil,
        codeChallenge: String? = nil,
        locale: StytchContracts2.MagicLinks.Email.LoginOrCreate.Request.Create.Locale? = nil
    ) async throws(Stytch.Failure) -> Stytch.MagicLinksEmailLoginOrCreateResponse {
        try await self.contract.magicLinks.email.loginOrCreate.create(
            StytchContracts2.MagicLinks.Email.LoginOrCreate.Request.Create(
                email: email,
                loginMagicLinkUrl: loginMagicLinkUrl,
                signupMagicLinkUrl: signupMagicLinkUrl,
                loginExpirationMinutes: loginExpirationMinutes,
                signupExpirationMinutes: signupExpirationMinutes,
                loginTemplateId: loginTemplateId,
                signupTemplateId: signupTemplateId,
                attributes: attributes,
                createUserAsPending: createUserAsPending,
                codeChallenge: codeChallenge,
                locale: locale
            )
        )
    }
}
