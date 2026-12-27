public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sso.Saml {
    public struct Item: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Sso.Saml {
    public func callAsFunction(_ organizationId: String) -> Stytch.Path.B2b.Sso.Saml.Item { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Sso.Saml.Item {
    public func create(
        _ headers: StytchContracts1.B2b.Sso.Saml.Request.CreateHeaders,
        _ request: StytchContracts1.B2b.Sso.Saml.Request.Create
    ) async throws(Stytch.Failure) -> Stytch.SSOSAMLCreateConnectionResponse {
        try await self.contract.b2b.sso.saml.create(organizationId: self.organizationId, headers, request)
    }
}
