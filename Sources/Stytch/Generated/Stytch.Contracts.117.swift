import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Passwords.Discovery.Email {
    public struct Reset: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords.Discovery.Email {
    public var reset: Stytch.Path.B2b.Passwords.Discovery.Email.Reset { .init(contract: contract) }
}

extension Stytch.Path.B2b.Passwords.Discovery.Email.Reset {
    public func create(passwordResetToken: String, password: String, pkceCodeVerifier: String? = nil) async throws(Stytch.Failure) -> Stytch.B2BPasswordsDiscoveryEmailResetResponse {
        try await self.contract.b2b.passwords.discovery.email.reset.create(
            StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Request.Create(passwordResetToken: passwordResetToken, password: password, pkceCodeVerifier: pkceCodeVerifier)
        )
    }
}
