public import Stytch_Types

extension Stytch.Path.B2b.Otps.Email {
    public struct Discovery: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Otps.Email {
    public var discovery: Stytch.Path.B2b.Otps.Email.Discovery { .init(contract: contract) }
}
