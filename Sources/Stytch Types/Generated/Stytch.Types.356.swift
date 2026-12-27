public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMName: Hashable, Sendable, JSON.Coded {
        public var formatted: String
        public var familyName: String
        public var givenName: String
        public var middleName: String
        public var honorificPrefix: String
        public var honorificSuffix: String

        public init(formatted: String, familyName: String, givenName: String, middleName: String, honorificPrefix: String, honorificSuffix: String) {
            self.formatted = formatted
            self.familyName = familyName
            self.givenName = givenName
            self.middleName = middleName
            self.honorificPrefix = honorificPrefix
            self.honorificSuffix = honorificSuffix
        }
    }
}
