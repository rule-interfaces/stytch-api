public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var networkProperties: Stytch.NetworkProperties
        public var browserProperties: Stytch.BrowserProperties

        public init(networkProperties: Stytch.NetworkProperties, browserProperties: Stytch.BrowserProperties) {
            self.networkProperties = networkProperties
            self.browserProperties = browserProperties
        }
    }
}
