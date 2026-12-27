public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Otps.Whatsapp {
    public struct Send: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Otps.Whatsapp {
    public var send: Stytch.Path.Otps.Whatsapp.Send { .init(contract: contract) }
}

extension Stytch.Path.Otps.Whatsapp.Send {
    public func create(
        phoneNumber: String,
        expirationMinutes: Int32? = nil,
        attributes: Stytch.Attributes? = nil,
        locale: StytchContracts2.Otps.Whatsapp.Send.Request.Create.Locale? = nil,
        userId: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.OTPWhatsAppSendResponse {
        try await self.contract.otps.whatsapp.send.create(
            StytchContracts2.Otps.Whatsapp.Send.Request.Create(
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
