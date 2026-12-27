public import Stytch_Types

extension Stytch.Path {
    public struct VerdictReasons: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var verdictReasons: Stytch.Path.VerdictReasons { .init(contract: contract) }
}
