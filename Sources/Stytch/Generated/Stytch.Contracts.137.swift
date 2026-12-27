public import Stytch_Types

extension Stytch.Path.B2b.Sso.External.Item {
    public struct Connections: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Sso.External.Item {
    public var connections: Stytch.Path.B2b.Sso.External.Item.Connections { .init(contract: contract, organizationId: organizationId) }
}
