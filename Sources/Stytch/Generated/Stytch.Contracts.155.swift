import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Users {
    public struct WebauthnRegistration: Sendable {
        package let contract: StytchContracts.API
        package let webauthnRegistrationId: String
    }
}

extension Stytch.Path.Users {
    public func webauthnRegistration(_ webauthnRegistrationId: String) -> Stytch.Path.Users.WebauthnRegistration { .init(contract: contract, webauthnRegistrationId: webauthnRegistrationId) }
}

extension Stytch.Path.Users.WebauthnRegistration {
    public func delete() async throws(Stytch.Failure) -> Stytch.UserDeleteWebAuthnRegistrationResponse {
        try await self.contract.users.webauthnRegistrations.delete(webauthnRegistrationId: self.webauthnRegistrationId)
    }
}
