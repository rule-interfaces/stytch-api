public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Otps.Email {
    public struct LoginOrCreate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Otps.Email {
    public var loginOrCreate: Stytch.Path.Otps.Email.LoginOrCreate { .init(contract: contract) }
}

extension Stytch.Path.Otps.Email.LoginOrCreate {
    public func create(
        email: String,
        expirationMinutes: Int32? = nil,
        attributes: Stytch.Attributes? = nil,
        createUserAsPending: Bool? = nil,
        locale: StytchContracts2.Otps.Email.LoginOrCreate.Request.Create.Locale? = nil,
        loginTemplateId: String? = nil,
        signupTemplateId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.OTPEmailLoginOrCreateResponse {
        try await self.contract.otps.email.loginOrCreate.create(
            StytchContracts2.Otps.Email.LoginOrCreate.Request.Create(
                email: email,
                expirationMinutes: expirationMinutes,
                attributes: attributes,
                createUserAsPending: createUserAsPending,
                locale: locale,
                loginTemplateId: loginTemplateId,
                signupTemplateId: signupTemplateId
            )
        )
    }
}
