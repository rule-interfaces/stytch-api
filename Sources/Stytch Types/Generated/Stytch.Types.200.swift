public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TOTPCreateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var totpId: String
        public var secret: String
        public var qrCode: String
        public var recoveryCodes: [String]
        public var user: Stytch.User
        public var userId: String
        public var statusCode: Int32

        public init(requestId: String, totpId: String, secret: String, qrCode: String, recoveryCodes: [String], user: Stytch.User, userId: String, statusCode: Int32) {
            self.requestId = requestId
            self.totpId = totpId
            self.secret = secret
            self.qrCode = qrCode
            self.recoveryCodes = recoveryCodes
            self.user = user
            self.userId = userId
            self.statusCode = statusCode
        }
    }
}
