public import Stytch_Types

extension Stytch.Path.Webauthn {
    public struct Credentials: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Webauthn {
    public var credentials: Stytch.Path.Webauthn.Credentials { .init(contract: contract) }
}
