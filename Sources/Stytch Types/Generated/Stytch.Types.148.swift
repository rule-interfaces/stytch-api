public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsumerRBACPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var statusCode: Int32
        public var policy: Stytch.ConsumerRBACPolicy?

        public init(requestId: String, statusCode: Int32, policy: Stytch.ConsumerRBACPolicy? = nil) {
            self.requestId = requestId
            self.statusCode = statusCode
            self.policy = policy
        }
    }
}
