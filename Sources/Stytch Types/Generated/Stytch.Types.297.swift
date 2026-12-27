public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LUDSRequirements: Hashable, Sendable, JSON.Coded {
        public var hasLowerCase: Bool
        public var hasUpperCase: Bool
        public var hasDigit: Bool
        public var hasSymbol: Bool
        public var missingComplexity: Int32
        public var missingCharacters: Int32

        public init(hasLowerCase: Bool, hasUpperCase: Bool, hasDigit: Bool, hasSymbol: Bool, missingComplexity: Int32, missingCharacters: Int32) {
            self.hasLowerCase = hasLowerCase
            self.hasUpperCase = hasUpperCase
            self.hasDigit = hasDigit
            self.hasSymbol = hasSymbol
            self.missingComplexity = missingComplexity
            self.missingCharacters = missingCharacters
        }
    }
}
