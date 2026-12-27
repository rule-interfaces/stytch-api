public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorAppFactor: Hashable, Sendable, JSON.Coded {
        public var totpId: String

        public init(totpId: String) {
            self.totpId = totpId
        }
    }
}
