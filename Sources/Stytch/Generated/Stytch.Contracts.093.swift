public import Stytch_Types

extension Stytch.Path.B2b.Otps {
    public struct Sms: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Otps {
    public var sms: Stytch.Path.B2b.Otps.Sms { .init(contract: contract) }
}
