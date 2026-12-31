public import Stytch_Types

extension Stytch.Path.B2b.Discovery {
    public struct IntermediateSessions: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Discovery {
    public var intermediateSessions: Stytch.Path.B2b.Discovery.IntermediateSessions { .init(contract: contract) }
}
