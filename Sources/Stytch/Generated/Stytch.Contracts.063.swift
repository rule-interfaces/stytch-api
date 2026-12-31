import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Impersonation {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Impersonation {
    public var authenticate: Stytch.Path.B2b.Impersonation.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Impersonation.Authenticate {
    public func create(impersonationToken: String) async throws(Stytch.Failure) -> Stytch.B2BImpersonationAuthenticateResponse {
        try await self.contract.b2b.impersonation.authenticate.create(StytchContracts1.B2b.Impersonation.Authenticate.Request.Create(impersonationToken: impersonationToken))
    }
}
