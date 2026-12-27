import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Users {
    public struct BiometricRegistration: Sendable {
        package let contract: StytchContracts.API
        package let biometricRegistrationId: String
    }
}

extension Stytch.Path.Users {
    public func biometricRegistration(_ biometricRegistrationId: String) -> Stytch.Path.Users.BiometricRegistration { .init(contract: contract, biometricRegistrationId: biometricRegistrationId) }
}

extension Stytch.Path.Users.BiometricRegistration {
    public func delete() async throws(Stytch.Failure) -> Stytch.UserDeleteBiometricRegistrationResponse {
        try await self.contract.users.biometricRegistrations.delete(biometricRegistrationId: self.biometricRegistrationId)
    }
}
