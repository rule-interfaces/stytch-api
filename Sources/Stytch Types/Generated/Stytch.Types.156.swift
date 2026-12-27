public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudRulesListResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var nextCursor: String
        public var rules: [Stytch.Rule]
        public var statusCode: Int32

        public init(requestId: String, nextCursor: String, rules: [Stytch.Rule], statusCode: Int32) {
            self.requestId = requestId
            self.nextCursor = nextCursor
            self.rules = rules
            self.statusCode = statusCode
        }
    }
}
