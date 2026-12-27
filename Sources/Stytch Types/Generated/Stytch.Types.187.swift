public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthAttachResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var oauthAttachToken: String
        public var statusCode: Int32

        public init(requestId: String, oauthAttachToken: String, statusCode: Int32) {
            self.requestId = requestId
            self.oauthAttachToken = oauthAttachToken
            self.statusCode = statusCode
        }
    }
}
