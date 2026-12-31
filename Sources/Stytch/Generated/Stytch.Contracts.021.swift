public import Stytch_Types

extension Stytch.Path.B2b.Organizations {
    public struct Members: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Organizations {
    public var members: Stytch.Path.B2b.Organizations.Members { .init(contract: contract) }
}
