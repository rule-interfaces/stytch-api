public import Stytch_Types

extension Stytch.Path.B2b {
    public struct RecoveryCodes: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var recoveryCodes: Stytch.Path.B2b.RecoveryCodes { .init(contract: contract) }
}
