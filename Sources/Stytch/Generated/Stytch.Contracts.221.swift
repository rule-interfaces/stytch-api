public import Stytch_Types

extension Stytch.Path {
    public struct Otps: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var otps: Stytch.Path.Otps { .init(contract: contract) }
}
