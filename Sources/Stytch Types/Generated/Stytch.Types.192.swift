public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OTPWhatsAppSendResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var userId: String
        public var phoneId: String
        public var statusCode: Int32

        public init(requestId: String, userId: String, phoneId: String, statusCode: Int32) {
            self.requestId = requestId
            self.userId = userId
            self.phoneId = phoneId
            self.statusCode = statusCode
        }
    }
}
