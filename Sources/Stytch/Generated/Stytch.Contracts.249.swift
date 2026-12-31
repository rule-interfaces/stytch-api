import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path {
    public struct WebauthnRegistration: Sendable {
        package let contract: StytchContracts.API
        package let webauthnRegistrationId: String
    }
}

extension Stytch.Path {
    public func webauthnRegistration(_ webauthnRegistrationId: String) -> Stytch.Path.WebauthnRegistration { .init(contract: contract, webauthnRegistrationId: webauthnRegistrationId) }
}

extension Stytch.Path.WebauthnRegistration {
    public func update(name: String) async throws(Stytch.Failure) -> Stytch.WebAuthnUpdateResponse {
        try await self.contract.webauthn.update(webauthnRegistrationId: self.webauthnRegistrationId, StytchContracts2.Webauthn.Request.Update(name: name))
    }
}
