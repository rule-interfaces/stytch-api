public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BIDPScopeResult: Hashable, Sendable, JSON.Coded {
        public var scope: String
        public var description: String
        public var isGrantable: Bool

        public init(scope: String, description: String, isGrantable: Bool) {
            self.scope = scope
            self.description = description
            self.isGrantable = isGrantable
        }
    }
}
