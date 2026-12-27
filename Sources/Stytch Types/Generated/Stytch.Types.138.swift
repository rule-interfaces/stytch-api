public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var userId: String
        public var emails: [Stytch.Email]
        public var phoneNumbers: [Stytch.PhoneNumber]
        public var cryptoWallets: [Stytch.CryptoWallet]
        public var user: Stytch.User
        public var statusCode: Int32

        public init(requestId: String, userId: String, emails: [Stytch.Email], phoneNumbers: [Stytch.PhoneNumber], cryptoWallets: [Stytch.CryptoWallet], user: Stytch.User, statusCode: Int32) {
            self.requestId = requestId
            self.userId = userId
            self.emails = emails
            self.phoneNumbers = phoneNumbers
            self.cryptoWallets = cryptoWallets
            self.user = user
            self.statusCode = statusCode
        }
    }
}
