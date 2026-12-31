public import Stytch_Types

extension Stytch.Path {
    public struct Impersonation: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var impersonation: Stytch.Path.Impersonation { .init(contract: contract) }
}
