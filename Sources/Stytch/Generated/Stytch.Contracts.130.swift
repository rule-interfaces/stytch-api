public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sso.Saml.Item.Connection {
    public struct Url: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Sso.Saml.Item.Connection {
    public var url: Stytch.Path.B2b.Sso.Saml.Item.Connection.Url { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}

extension Stytch.Path.B2b.Sso.Saml.Item.Connection.Url {
    public func update(
        _ headers: StytchContracts1.B2b.Sso.Saml.Connections.Url.Request.UpdateHeaders,
        _ request: StytchContracts1.B2b.Sso.Saml.Connections.Url.Request.Update
    ) async throws(Stytch.Failure) -> Stytch.SSOSAMLUpdateByURLResponse {
        try await self.contract.b2b.sso.saml.connections.url.update(organizationId: self.organizationId, connectionId: self.connectionId, headers, request)
    }
}
