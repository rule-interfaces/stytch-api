public import Stytch_Types

extension Stytch.Path.Otps {
    public struct Sms: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Otps {
    public var sms: Stytch.Path.Otps.Sms { .init(contract: contract) }
}
