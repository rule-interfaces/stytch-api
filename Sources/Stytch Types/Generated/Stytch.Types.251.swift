public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BiometricRegistration: Hashable, Sendable, JSON.Coded {
        public var biometricRegistrationId: String
        public var verified: Bool

        public init(biometricRegistrationId: String, verified: Bool) {
            self.biometricRegistrationId = biometricRegistrationId
            self.verified = verified
        }
    }
}
