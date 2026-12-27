public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.MagicLinks.Email {
    public struct Send: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.MagicLinks.Email {
    public var send: Stytch.Path.MagicLinks.Email.Send { .init(contract: contract) }
}

extension Stytch.Path.MagicLinks.Email.Send {
    public func create(
        email: String,
        loginTemplateId: String? = nil,
        attributes: Stytch.Attributes? = nil,
        loginMagicLinkUrl: String? = nil,
        signupMagicLinkUrl: String? = nil,
        loginExpirationMinutes: Int32? = nil,
        signupExpirationMinutes: Int32? = nil,
        codeChallenge: String? = nil,
        userId: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        locale: StytchContracts2.MagicLinks.Email.Send.Request.Create.Locale? = nil,
        signupTemplateId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.MagicLinksEmailSendResponse {
        try await self.contract.magicLinks.email.send.create(
            StytchContracts2.MagicLinks.Email.Send.Request.Create(
                email: email,
                loginTemplateId: loginTemplateId,
                attributes: attributes,
                loginMagicLinkUrl: loginMagicLinkUrl,
                signupMagicLinkUrl: signupMagicLinkUrl,
                loginExpirationMinutes: loginExpirationMinutes,
                signupExpirationMinutes: signupExpirationMinutes,
                codeChallenge: codeChallenge,
                userId: userId,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                locale: locale,
                signupTemplateId: signupTemplateId
            )
        )
    }
}
