public import Stytch_Types

extension Stytch.Path.B2b.Scim {
    public struct Item: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Scim {
    public func callAsFunction(_ organizationId: String) -> Stytch.Path.B2b.Scim.Item { .init(contract: contract, organizationId: organizationId) }
}
