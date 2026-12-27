public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMManager: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var ref: String
        public var displayName: String

        public init(value: String, ref: String, displayName: String) {
            self.value = value
            self.ref = ref
            self.displayName = displayName
        }
    }
}
