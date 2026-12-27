public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserCreateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var userId: String
        public var emailId: String
        public var status: String
        public var phoneId: String
        public var user: Stytch.User
        public var statusCode: Int32

        public init(requestId: String, userId: String, emailId: String, status: String, phoneId: String, user: Stytch.User, statusCode: Int32) {
            self.requestId = requestId
            self.userId = userId
            self.emailId = emailId
            self.status = status
            self.phoneId = phoneId
            self.user = user
            self.statusCode = statusCode
        }
    }
}
