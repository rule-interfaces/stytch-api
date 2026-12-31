public import Stytch_Types

extension Stytch.Path {
    public struct Fingerprint: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var fingerprint: Stytch.Path.Fingerprint { .init(contract: contract) }
}
