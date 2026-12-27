public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BPasswordStrengthCheckResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var validPassword: Bool
        public var score: Int32
        public var breachedPassword: Bool
        public var strengthPolicy: String
        public var breachDetectionOnCreate: Bool
        public var statusCode: Int32
        public var ludsFeedback: Stytch.LudsFeedback?
        public var zxcvbnFeedback: Stytch.ZxcvbnFeedback?

        public init(
            requestId: String,
            validPassword: Bool,
            score: Int32,
            breachedPassword: Bool,
            strengthPolicy: String,
            breachDetectionOnCreate: Bool,
            statusCode: Int32,
            ludsFeedback: Stytch.LudsFeedback? = nil,
            zxcvbnFeedback: Stytch.ZxcvbnFeedback? = nil
        ) {
            self.requestId = requestId
            self.validPassword = validPassword
            self.score = score
            self.breachedPassword = breachedPassword
            self.strengthPolicy = strengthPolicy
            self.breachDetectionOnCreate = breachDetectionOnCreate
            self.statusCode = statusCode
            self.ludsFeedback = ludsFeedback
            self.zxcvbnFeedback = zxcvbnFeedback
        }
    }
}
