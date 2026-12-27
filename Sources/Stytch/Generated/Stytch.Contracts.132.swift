public import Stytch_Types

extension Stytch.Path.B2b.Sso.Saml.Item.Connection {
    public struct EncryptionPrivateKeys: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Sso.Saml.Item.Connection {
    public var encryptionPrivateKeys: Stytch.Path.B2b.Sso.Saml.Item.Connection.EncryptionPrivateKeys { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}
