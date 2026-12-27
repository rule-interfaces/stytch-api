public import Stytch_Types

extension Stytch.Path.Users {
    public struct CryptoWallets: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Users {
    public var cryptoWallets: Stytch.Path.Users.CryptoWallets { .init(contract: contract) }
}
