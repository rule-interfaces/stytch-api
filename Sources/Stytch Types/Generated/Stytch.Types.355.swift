public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMX509Certificate: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var type: String
        public var primary: Bool

        public init(value: String, type: String, primary: Bool) {
            self.value = value
            self.type = type
            self.primary = primary
        }
    }
}
