public import Stytch_Types

extension Stytch.Path.Users {
    public struct WebauthnRegistrations: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Users {
    public var webauthnRegistrations: Stytch.Path.Users.WebauthnRegistrations { .init(contract: contract) }
}
