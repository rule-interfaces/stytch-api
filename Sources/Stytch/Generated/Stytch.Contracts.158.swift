import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Users {
    public struct Password: Sendable {
        package let contract: StytchContracts.API
        package let passwordId: String
    }
}

extension Stytch.Path.Users {
    public func password(_ passwordId: String) -> Stytch.Path.Users.Password { .init(contract: contract, passwordId: passwordId) }
}

extension Stytch.Path.Users.Password {
    public func delete() async throws(Stytch.Failure) -> Stytch.UserDeletePasswordResponse { try await self.contract.users.passwords.delete(passwordId: self.passwordId) }
}
