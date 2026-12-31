public import Stytch_Types

extension Stytch.Path.B2b.Sso.Saml.Item.Connection {
    public struct VerificationCertificates: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Sso.Saml.Item.Connection {
    public var verificationCertificates: Stytch.Path.B2b.Sso.Saml.Item.Connection.VerificationCertificates { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}
