public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OTPWhatsAppLoginOrCreateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var userId: String
        public var phoneId: String
        public var userCreated: Bool
        public var statusCode: Int32

        public init(requestId: String, userId: String, phoneId: String, userCreated: Bool, statusCode: Int32) {
            self.requestId = requestId
            self.userId = userId
            self.phoneId = phoneId
            self.userCreated = userCreated
            self.statusCode = statusCode
        }
    }
}
