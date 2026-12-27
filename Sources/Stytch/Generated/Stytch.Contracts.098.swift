public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Otps.Email {
    public struct LoginOrSignup: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Otps.Email {
    public var loginOrSignup: Stytch.Path.B2b.Otps.Email.LoginOrSignup { .init(contract: contract) }
}

extension Stytch.Path.B2b.Otps.Email.LoginOrSignup {
    public func create(
        organizationId: String,
        emailAddress: String,
        loginTemplateId: String? = nil,
        signupTemplateId: String? = nil,
        locale: StytchContracts1.B2b.Otps.Email.LoginOrSignup.Request.Create.Locale? = nil,
        loginExpirationMinutes: Int32? = nil,
        signupExpirationMinutes: Int32? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BOTPEmailLoginOrSignupResponse {
        try await self.contract.b2b.otps.email.loginOrSignup.create(
            StytchContracts1.B2b.Otps.Email.LoginOrSignup.Request.Create(
                organizationId: organizationId,
                emailAddress: emailAddress,
                loginTemplateId: loginTemplateId,
                signupTemplateId: signupTemplateId,
                locale: locale,
                loginExpirationMinutes: loginExpirationMinutes,
                signupExpirationMinutes: signupExpirationMinutes
            )
        )
    }
}
