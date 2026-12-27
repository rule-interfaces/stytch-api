public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordStrengthCheckResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var validPassword: Bool
        public var score: Int32
        public var breachedPassword: Bool
        public var strengthPolicy: String
        public var breachDetectionOnCreate: Bool
        public var statusCode: Int32
        public var feedback: Stytch.Feedback?

        public init(
            requestId: String,
            validPassword: Bool,
            score: Int32,
            breachedPassword: Bool,
            strengthPolicy: String,
            breachDetectionOnCreate: Bool,
            statusCode: Int32,
            feedback: Stytch.Feedback? = nil
        ) {
            self.requestId = requestId
            self.validPassword = validPassword
            self.score = score
            self.breachedPassword = breachedPassword
            self.strengthPolicy = strengthPolicy
            self.breachDetectionOnCreate = breachDetectionOnCreate
            self.statusCode = statusCode
            self.feedback = feedback
        }
    }
}
