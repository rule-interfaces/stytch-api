public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetiredEmail: Hashable, Sendable, JSON.Coded {
        public var emailId: String
        public var emailAddress: String

        public init(emailId: String, emailAddress: String) {
            self.emailId = emailId
            self.emailAddress = emailAddress
        }
    }
}
