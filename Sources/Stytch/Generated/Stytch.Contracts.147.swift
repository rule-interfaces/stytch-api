public import Stytch_Types

extension Stytch.Path.Users {
    public struct BiometricRegistrations: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Users {
    public var biometricRegistrations: Stytch.Path.Users.BiometricRegistrations { .init(contract: contract) }
}
