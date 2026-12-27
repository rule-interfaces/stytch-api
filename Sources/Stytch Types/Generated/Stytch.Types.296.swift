public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserProperties: Hashable, Sendable, JSON.Coded {
        public var userAgent: String

        public init(userAgent: String) {
            self.userAgent = userAgent
        }
    }
}
