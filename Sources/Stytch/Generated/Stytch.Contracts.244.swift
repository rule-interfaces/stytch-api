import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Webauthn {
    public struct CredentialsStep: Sendable {
        package let contract: StytchContracts.API
        package let userId: String
        package let domain: String
    }
}

extension Stytch.Path.Webauthn {
    public func credentials(_ userId: String, _ domain: String) -> Stytch.Path.Webauthn.CredentialsStep { .init(contract: contract, userId: userId, domain: domain) }
}

extension Stytch.Path.Webauthn.CredentialsStep {
    public func get() async throws(Stytch.Failure) -> Stytch.WebAuthnListCredentialsResponse { try await self.contract.webauthn.credentials.get(userId: self.userId, domain: self.domain) }
}
