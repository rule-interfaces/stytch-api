public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActiveSCIMConnection: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var displayName: String
        public var bearerTokenLastFour: String
        public var bearerTokenExpiresAt: String?

        public init(connectionId: String, displayName: String, bearerTokenLastFour: String, bearerTokenExpiresAt: String? = nil) {
            self.connectionId = connectionId
            self.displayName = displayName
            self.bearerTokenLastFour = bearerTokenLastFour
            self.bearerTokenExpiresAt = bearerTokenExpiresAt
        }
    }
}
