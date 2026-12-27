public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TOTPRecoveryCodesResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var userId: String
        public var totps: [Stytch.TOTP]
        public var statusCode: Int32

        public init(requestId: String, userId: String, totps: [Stytch.TOTP], statusCode: Int32) {
            self.requestId = requestId
            self.userId = userId
            self.totps = totps
            self.statusCode = statusCode
        }
    }
}
