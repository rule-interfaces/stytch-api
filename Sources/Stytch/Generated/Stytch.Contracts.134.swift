import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sso.Saml.Item.Connection {
    public struct PrivateKey: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
        package let privateKeyId: String
    }
}

extension Stytch.Path.B2b.Sso.Saml.Item.Connection {
    public func privateKey(_ privateKeyId: String) -> Stytch.Path.B2b.Sso.Saml.Item.Connection.PrivateKey {
        .init(contract: contract, organizationId: organizationId, connectionId: connectionId, privateKeyId: privateKeyId)
    }
}

extension Stytch.Path.B2b.Sso.Saml.Item.Connection.PrivateKey {
    public func delete(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.SSOSAMLDeleteEncryptionPrivateKeyResponse {
        try await self.contract.b2b.sso.saml.connections.encryptionPrivateKeys.delete(
            organizationId: self.organizationId,
            connectionId: self.connectionId,
            privateKeyId: self.privateKeyId,
            StytchContracts1.B2b.Sso.Saml.Connections.EncryptionPrivateKeys.Request.DeleteHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }
}
