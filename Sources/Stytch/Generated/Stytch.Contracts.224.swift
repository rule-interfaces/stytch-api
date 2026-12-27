public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Otps.Sms {
    public struct Send: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Otps.Sms {
    public var send: Stytch.Path.Otps.Sms.Send { .init(contract: contract) }
}

extension Stytch.Path.Otps.Sms.Send {
    public func create(
        phoneNumber: String,
        expirationMinutes: Int32? = nil,
        attributes: Stytch.Attributes? = nil,
        locale: StytchContracts2.Otps.Sms.Send.Request.Create.Locale? = nil,
        userId: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.OTPSMSSendResponse {
        try await self.contract.otps.sms.send.create(
            StytchContracts2.Otps.Sms.Send.Request.Create(
                phoneNumber: phoneNumber,
                expirationMinutes: expirationMinutes,
                attributes: attributes,
                locale: locale,
                userId: userId,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt
            )
        )
    }
}
