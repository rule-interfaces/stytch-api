public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumber: Hashable, Sendable, JSON.Coded {
        public var phoneId: String
        public var phoneNumber: String
        public var verified: Bool

        public init(phoneId: String, phoneNumber: String, verified: Bool) {
            self.phoneId = phoneId
            self.phoneNumber = phoneNumber
            self.verified = verified
        }
    }
}
