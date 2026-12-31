public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.Members {
    public struct Passwords: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.Members {
    public var passwords: Stytch.Path.B2b.Organizations.Item.Members.Passwords { .init(contract: contract, organizationId: organizationId) }
}
