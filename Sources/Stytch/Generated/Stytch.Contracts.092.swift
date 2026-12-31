public import Stytch_Types

extension Stytch.Path.B2b {
    public struct Otps: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var otps: Stytch.Path.B2b.Otps { .init(contract: contract) }
}
