public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberRoleSource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var details: JSON?

        public init(type: String, details: JSON? = nil) {
            self.type = type
            self.details = details
        }
    }
}
