public import Stytch_Types

extension Stytch.Path {
    public struct Webauthn: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var webauthn: Stytch.Path.Webauthn { .init(contract: contract) }
}
