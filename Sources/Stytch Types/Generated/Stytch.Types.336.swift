public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HubspotOAuthExchangeFactor: Hashable, Sendable, JSON.Coded {
        public var emailId: String

        public init(emailId: String) {
            self.emailId = emailId
        }
    }
}
