public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedAppsResultsMetadata: Hashable, Sendable, JSON.Coded {
        public var total: Int32
        public var nextCursor: String?

        public init(total: Int32, nextCursor: String? = nil) {
            self.total = total
            self.nextCursor = nextCursor
        }
    }
}
