public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumberFactor: Hashable, Sendable, JSON.Coded {
        public var phoneId: String
        public var phoneNumber: String

        public init(phoneId: String, phoneNumber: String) {
            self.phoneId = phoneId
            self.phoneNumber = phoneNumber
        }
    }
}
