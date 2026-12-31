public import Stytch_Types

extension Stytch.Path.B2b {
    public struct Discovery: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var discovery: Stytch.Path.B2b.Discovery { .init(contract: contract) }
}
