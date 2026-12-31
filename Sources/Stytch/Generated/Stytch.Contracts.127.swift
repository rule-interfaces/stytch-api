public import Stytch_Types

extension Stytch.Path.B2b.Sso.Saml.Item {
    public struct Connections: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Sso.Saml.Item {
    public var connections: Stytch.Path.B2b.Sso.Saml.Item.Connections { .init(contract: contract, organizationId: organizationId) }
}
