public import Stytch_Types

extension Stytch.Path.Otps {
    public struct Whatsapp: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Otps {
    public var whatsapp: Stytch.Path.Otps.Whatsapp { .init(contract: contract) }
}
