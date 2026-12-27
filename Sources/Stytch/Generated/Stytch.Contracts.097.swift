public import Stytch_Types

extension Stytch.Path.B2b.Otps {
    public struct Email: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Otps {
    public var email: Stytch.Path.B2b.Otps.Email { .init(contract: contract) }
}
