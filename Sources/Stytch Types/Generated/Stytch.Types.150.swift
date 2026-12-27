public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CryptoWalletAuthenticateStartResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var userId: String
        public var challenge: String
        public var userCreated: Bool
        public var statusCode: Int32

        public init(requestId: String, userId: String, challenge: String, userCreated: Bool, statusCode: Int32) {
            self.requestId = requestId
            self.userId = userId
            self.challenge = challenge
            self.userCreated = userCreated
            self.statusCode = statusCode
        }
    }
}
