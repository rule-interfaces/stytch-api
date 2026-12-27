public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImpersonatedFactor: Hashable, Sendable, JSON.Coded {
        public var impersonatorId: String
        public var impersonatorEmailAddress: String

        public init(impersonatorId: String, impersonatorEmailAddress: String) {
            self.impersonatorId = impersonatorId
            self.impersonatorEmailAddress = impersonatorEmailAddress
        }
    }
}
