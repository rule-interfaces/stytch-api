public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var emailId: String
        public var email: String
        public var verified: Bool

        public init(emailId: String, email: String, verified: Bool) {
            self.emailId = emailId
            self.email = email
            self.verified = verified
        }
    }
}
