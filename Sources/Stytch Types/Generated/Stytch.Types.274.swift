public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActiveSSOConnection: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var displayName: String
        public var identityProvider: String

        public init(connectionId: String, displayName: String, identityProvider: String) {
            self.connectionId = connectionId
            self.displayName = displayName
            self.identityProvider = identityProvider
        }
    }
}
