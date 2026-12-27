public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedAuthTokenFactor: Hashable, Sendable, JSON.Coded {
        public var tokenId: String

        public init(tokenId: String) {
            self.tokenId = tokenId
        }
    }
}
