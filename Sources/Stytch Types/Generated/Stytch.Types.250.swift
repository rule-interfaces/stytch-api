public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CryptoWallet: Hashable, Sendable, JSON.Coded {
        public var cryptoWalletId: String
        public var cryptoWalletAddress: String
        public var cryptoWalletType: String
        public var verified: Bool

        public init(cryptoWalletId: String, cryptoWalletAddress: String, cryptoWalletType: String, verified: Bool) {
            self.cryptoWalletId = cryptoWalletId
            self.cryptoWalletAddress = cryptoWalletAddress
            self.cryptoWalletType = cryptoWalletType
            self.verified = verified
        }
    }
}
