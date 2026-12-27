public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZxcvbnFeedback: Hashable, Sendable, JSON.Coded {
        public var warning: String
        public var suggestions: [String]

        public init(warning: String, suggestions: [String]) {
            self.warning = warning
            self.suggestions = suggestions
        }
    }
}
