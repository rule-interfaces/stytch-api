public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMAttributesGroup: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var display: String

        public init(value: String, display: String) {
            self.value = value
            self.display = display
        }
    }
}
