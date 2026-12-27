public import Stytch_Types

extension Stytch.Path.Otps {
    public struct Email: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Otps {
    public var email: Stytch.Path.Otps.Email { .init(contract: contract) }
}
