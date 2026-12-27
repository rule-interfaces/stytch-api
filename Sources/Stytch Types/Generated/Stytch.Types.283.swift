public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberOptions: Hashable, Sendable, JSON.Coded {
        public var mfaPhoneNumber: String
        public var totpRegistrationId: String

        public init(mfaPhoneNumber: String, totpRegistrationId: String) {
            self.mfaPhoneNumber = mfaPhoneNumber
            self.totpRegistrationId = totpRegistrationId
        }
    }
}
