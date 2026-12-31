import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Users {
    public struct CryptoWallet: Sendable {
        package let contract: StytchContracts.API
        package let cryptoWalletId: String
    }
}

extension Stytch.Path.Users {
    public func cryptoWallet(_ cryptoWalletId: String) -> Stytch.Path.Users.CryptoWallet { .init(contract: contract, cryptoWalletId: cryptoWalletId) }
}

extension Stytch.Path.Users.CryptoWallet {
    public func delete() async throws(Stytch.Failure) -> Stytch.UserDeleteCryptoWalletResponse { try await self.contract.users.cryptoWallets.delete(cryptoWalletId: self.cryptoWalletId) }
}
