public import Stytch_Types

extension Stytch.Path.Users {
    public struct PhoneNumbers: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Users {
    public var phoneNumbers: Stytch.Path.Users.PhoneNumbers { .init(contract: contract) }
}
