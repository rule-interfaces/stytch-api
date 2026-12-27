public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressInformation: Hashable, Sendable, JSON.Coded {
        public var hasKnownBounces: Bool
        public var hasValidSyntax: Bool
        public var isSuspectedRoleAddress: Bool
        public var normalizedEmail: String
        public var tumblingCharacterCount: Int32

        public init(hasKnownBounces: Bool, hasValidSyntax: Bool, isSuspectedRoleAddress: Bool, normalizedEmail: String, tumblingCharacterCount: Int32) {
            self.hasKnownBounces = hasKnownBounces
            self.hasValidSyntax = hasValidSyntax
            self.isSuspectedRoleAddress = isSuspectedRoleAddress
            self.normalizedEmail = normalizedEmail
            self.tumblingCharacterCount = tumblingCharacterCount
        }
    }
}
