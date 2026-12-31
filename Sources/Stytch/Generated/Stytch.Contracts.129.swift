import Stytch_Contracts_1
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
    public func update(metadataUrl: String, xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.SSOSAMLUpdateByURLResponse {
        try await self.contract.b2b.sso.saml.connections.url.update(
            organizationId: self.organizationId,
            connectionId: self.connectionId,
            StytchContracts1.B2b.Sso.Saml.Connections.Url.Request.UpdateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Sso.Saml.Connections.Url.Request.Update(metadataUrl: metadataUrl)
        )
    }
}
