public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesforceOAuthFactor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var providerSubject: String
        public var emailId: String?

        public init(id: String, providerSubject: String, emailId: String? = nil) {
            self.id = id
            self.providerSubject = providerSubject
            self.emailId = emailId
        }
    }
}
