public import Stytch_Types

extension Stytch.Path {
    public struct Projects: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var projects: Stytch.Path.Projects { .init(contract: contract) }
}
