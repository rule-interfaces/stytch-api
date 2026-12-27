public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTOTP: Hashable, Sendable, JSON.Coded {
        public var totpId: String
        public var verified: Bool

        public init(totpId: String, verified: Bool) {
            self.totpId = totpId
            self.verified = verified
        }
    }
}
