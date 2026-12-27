public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sso.Saml.Item {
    public struct Connection: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Sso.Saml.Item {
    public func connection(_ connectionId: String) -> Stytch.Path.B2b.Sso.Saml.Item.Connection { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}

extension Stytch.Path.B2b.Sso.Saml.Item.Connection {
    public func update(
        _ headers: StytchContracts1.B2b.Sso.Saml.Connections.Request.UpdateHeaders,
        _ request: StytchContracts1.B2b.Sso.Saml.Connections.Request.Update
    ) async throws(Stytch.Failure) -> Stytch.SSOSAMLUpdateConnectionResponse {
        try await self.contract.b2b.sso.saml.connections.update(organizationId: self.organizationId, connectionId: self.connectionId, headers, request)
    }
}
