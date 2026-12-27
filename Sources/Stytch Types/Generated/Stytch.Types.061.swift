public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BRBACPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var statusCode: Int32
        public var policy: Stytch.B2BRBACPolicy?

        public init(requestId: String, statusCode: Int32, policy: Stytch.B2BRBACPolicy? = nil) {
            self.requestId = requestId
            self.statusCode = statusCode
            self.policy = policy
        }
    }
}
