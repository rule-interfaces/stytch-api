public import Stytch_Types

extension Stytch.Path.B2b.Scim.Item.ConnectionStep {
    public struct Rotate: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Scim.Item.ConnectionStep {
    public var rotate: Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}
