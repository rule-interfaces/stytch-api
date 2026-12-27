public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var ipMatchRequired: Bool
        public var userAgentMatchRequired: Bool

        public init(ipMatchRequired: Bool, userAgentMatchRequired: Bool) {
            self.ipMatchRequired = ipMatchRequired
            self.userAgentMatchRequired = userAgentMatchRequired
        }
    }
}
