public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sso.Oidc {
    public struct Item: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Sso.Oidc {
    public func callAsFunction(_ organizationId: String) -> Stytch.Path.B2b.Sso.Oidc.Item { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Sso.Oidc.Item {
    public func create(
        _ headers: StytchContracts1.B2b.Sso.Oidc.Request.CreateHeaders,
        _ request: StytchContracts1.B2b.Sso.Oidc.Request.Create
    ) async throws(Stytch.Failure) -> Stytch.SSOOIDCCreateConnectionResponse {
        try await self.contract.b2b.sso.oidc.create(organizationId: self.organizationId, headers, request)
    }
}
