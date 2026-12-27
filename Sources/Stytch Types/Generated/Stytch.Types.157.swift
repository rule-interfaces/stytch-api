public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudVerdictReasonsOverrideResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var verdictReasonAction: Stytch.VerdictReasonAction
        public var statusCode: Int32

        public init(requestId: String, verdictReasonAction: Stytch.VerdictReasonAction, statusCode: Int32) {
            self.requestId = requestId
            self.verdictReasonAction = verdictReasonAction
            self.statusCode = statusCode
        }
    }
}
