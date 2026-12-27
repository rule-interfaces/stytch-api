public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BiometricRegistrations: BiometricRegistrations.Interface, Sendable {
        public protocol Interface {
            func delete(biometricRegistrationId: String) async throws(Stytch.Failure) -> Stytch.UserDeleteBiometricRegistrationResponse
        }
    }
}

extension StytchContracts2.Users.BiometricRegistrations: HTTP.Interface {}

extension StytchContracts2.Users.BiometricRegistrations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users/biometric_registrations"
        \.biometricRegistrationId
    }
}
