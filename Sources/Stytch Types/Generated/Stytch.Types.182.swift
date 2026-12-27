public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordsEmailResetStartResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var userId: String
        public var emailId: String
        public var statusCode: Int32

        public init(requestId: String, userId: String, emailId: String, statusCode: Int32) {
            self.requestId = requestId
            self.userId = userId
            self.emailId = emailId
            self.statusCode = statusCode
        }
    }
}
