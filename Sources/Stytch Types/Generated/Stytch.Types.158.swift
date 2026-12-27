public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudVerdictReasonsListResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var verdictReasonActions: [Stytch.VerdictReasonAction]
        public var statusCode: Int32

        public init(requestId: String, verdictReasonActions: [Stytch.VerdictReasonAction], statusCode: Int32) {
            self.requestId = requestId
            self.verdictReasonActions = verdictReasonActions
            self.statusCode = statusCode
        }
    }
}
