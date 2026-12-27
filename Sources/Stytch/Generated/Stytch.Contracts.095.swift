public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Otps.Sms {
    public struct Send: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Otps.Sms {
    public var send: Stytch.Path.B2b.Otps.Sms.Send { .init(contract: contract) }
}

extension Stytch.Path.B2b.Otps.Sms.Send {
    public func create(
        organizationId: String,
        memberId: String,
        mfaPhoneNumber: String? = nil,
        locale: StytchContracts1.B2b.Otps.Sms.Send.Request.Create.Locale? = nil,
        intermediateSessionToken: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BOTPSMSSendResponse {
        try await self.contract.b2b.otps.sms.send.create(
            StytchContracts1.B2b.Otps.Sms.Send.Request.Create(
                organizationId: organizationId,
                memberId: memberId,
                mfaPhoneNumber: mfaPhoneNumber,
                locale: locale,
                intermediateSessionToken: intermediateSessionToken,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt
            )
        )
    }
}
