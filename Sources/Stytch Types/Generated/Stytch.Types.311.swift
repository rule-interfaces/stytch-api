public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CryptoWalletFactor: Hashable, Sendable, JSON.Coded {
        public var cryptoWalletId: String
        public var cryptoWalletAddress: String
        public var cryptoWalletType: String

        public init(cryptoWalletId: String, cryptoWalletAddress: String, cryptoWalletType: String) {
            self.cryptoWalletId = cryptoWalletId
            self.cryptoWalletAddress = cryptoWalletAddress
            self.cryptoWalletType = cryptoWalletType
        }
    }
}
