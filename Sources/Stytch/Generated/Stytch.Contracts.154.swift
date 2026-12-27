import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Users {
    public struct Phone: Sendable {
        package let contract: StytchContracts.API
        package let phoneId: String
    }
}

extension Stytch.Path.Users {
    public func phone(_ phoneId: String) -> Stytch.Path.Users.Phone { .init(contract: contract, phoneId: phoneId) }
}

extension Stytch.Path.Users.Phone {
    public func delete() async throws(Stytch.Failure) -> Stytch.UserDeletePhoneNumberResponse { try await self.contract.users.phoneNumbers.delete(phoneId: self.phoneId) }
}
