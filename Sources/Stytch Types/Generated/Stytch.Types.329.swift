public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BiometricFactor: Hashable, Sendable, JSON.Coded {
        public var biometricRegistrationId: String

        public init(biometricRegistrationId: String) {
            self.biometricRegistrationId = biometricRegistrationId
        }
    }
}
