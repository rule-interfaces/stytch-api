import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Otps.Email.Discovery {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Otps.Email.Discovery {
    public var authenticate: Stytch.Path.B2b.Otps.Email.Discovery.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Otps.Email.Discovery.Authenticate {
    public func create(emailAddress: String, code: String) async throws(Stytch.Failure) -> Stytch.B2BOTPEmailDiscoveryAuthenticateResponse {
        try await self.contract.b2b.otps.email.discovery.authenticate.create(StytchContracts1.B2b.Otps.Email.Discovery.Authenticate.Request.Create(emailAddress: emailAddress, code: code))
    }
}
