public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Otps.Sms {
    public struct LoginOrCreate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Otps.Sms {
    public var loginOrCreate: Stytch.Path.Otps.Sms.LoginOrCreate { .init(contract: contract) }
}

extension Stytch.Path.Otps.Sms.LoginOrCreate {
    public func create(
        phoneNumber: String,
        expirationMinutes: Int32? = nil,
        attributes: Stytch.Attributes? = nil,
        createUserAsPending: Bool? = nil,
        locale: StytchContracts2.Otps.Sms.LoginOrCreate.Request.Create.Locale? = nil
    ) async throws(Stytch.Failure) -> Stytch.OTPSMSLoginOrCreateResponse {
        try await self.contract.otps.sms.loginOrCreate.create(
            StytchContracts2.Otps.Sms.LoginOrCreate.Request.Create(
                phoneNumber: phoneNumber,
                expirationMinutes: expirationMinutes,
                attributes: attributes,
                createUserAsPending: createUserAsPending,
                locale: locale
            )
        )
    }
}
