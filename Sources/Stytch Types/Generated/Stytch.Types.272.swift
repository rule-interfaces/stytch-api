public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TOTP: Hashable, Sendable, JSON.Coded {
        public var totpId: String
        public var verified: Bool
        public var recoveryCodes: [String]

        public init(totpId: String, verified: Bool, recoveryCodes: [String]) {
            self.totpId = totpId
            self.verified = verified
            self.recoveryCodes = recoveryCodes
        }
    }
}
