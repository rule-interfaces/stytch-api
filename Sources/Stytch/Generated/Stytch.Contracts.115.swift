import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Passwords.Discovery {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords.Discovery {
    public var authenticate: Stytch.Path.B2b.Passwords.Discovery.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Passwords.Discovery.Authenticate {
    public func create(emailAddress: String, password: String) async throws(Stytch.Failure) -> Stytch.B2BPasswordsDiscoveryAuthenticateResponse {
        try await self.contract.b2b.passwords.discovery.authenticate.create(StytchContracts1.B2b.Passwords.Discovery.Authenticate.Request.Create(emailAddress: emailAddress, password: password))
    }
}
