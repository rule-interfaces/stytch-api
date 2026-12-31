public import Stytch_Types

extension Stytch.Path.B2b {
    public struct Impersonation: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var impersonation: Stytch.Path.B2b.Impersonation { .init(contract: contract) }
}
