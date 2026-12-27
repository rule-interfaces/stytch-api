public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feedback: Hashable, Sendable, JSON.Coded {
        public var warning: String
        public var suggestions: [String]
        public var ludsRequirements: Stytch.LUDSRequirements?

        public init(warning: String, suggestions: [String], ludsRequirements: Stytch.LUDSRequirements? = nil) {
            self.warning = warning
            self.suggestions = suggestions
            self.ludsRequirements = ludsRequirements
        }
    }
}
