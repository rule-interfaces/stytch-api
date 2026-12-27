import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Impersonation {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Impersonation {
    public var authenticate: Stytch.Path.Impersonation.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.Impersonation.Authenticate {
    public func create(impersonationToken: String) async throws(Stytch.Failure) -> Stytch.ImpersonationAuthenticateResponse {
        try await self.contract.impersonation.authenticate.create(StytchContracts2.Impersonation.Authenticate.Request.Create(impersonationToken: impersonationToken))
    }
}
