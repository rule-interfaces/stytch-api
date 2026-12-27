public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sso.External {
    public struct Item: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Sso.External {
    public func callAsFunction(_ organizationId: String) -> Stytch.Path.B2b.Sso.External.Item { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Sso.External.Item {
    public func create(
        _ headers: StytchContracts1.B2b.Sso.External.Request.CreateHeaders,
        _ request: StytchContracts1.B2b.Sso.External.Request.Create
    ) async throws(Stytch.Failure) -> Stytch.SSOExternalCreateConnectionResponse {
        try await self.contract.b2b.sso.external.create(organizationId: self.organizationId, headers, request)
    }
}
