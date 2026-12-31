public import Stytch_Types

extension Stytch.Path {
    public struct CryptoWallets: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var cryptoWallets: Stytch.Path.CryptoWallets { .init(contract: contract) }
}
