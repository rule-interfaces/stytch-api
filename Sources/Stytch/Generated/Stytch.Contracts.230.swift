public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Otps.Email {
    public struct Send: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Otps.Email {
    public var send: Stytch.Path.Otps.Email.Send { .init(contract: contract) }
}

extension Stytch.Path.Otps.Email.Send {
    public func create(
        email: String,
        expirationMinutes: Int32? = nil,
        attributes: Stytch.Attributes? = nil,
        locale: StytchContracts2.Otps.Email.Send.Request.Create.Locale? = nil,
        userId: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        loginTemplateId: String? = nil,
        signupTemplateId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.OTPEmailSendResponse {
        try await self.contract.otps.email.send.create(
            StytchContracts2.Otps.Email.Send.Request.Create(
                email: email,
                expirationMinutes: expirationMinutes,
                attributes: attributes,
                locale: locale,
                userId: userId,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                loginTemplateId: loginTemplateId,
                signupTemplateId: signupTemplateId
            )
        )
    }
}
