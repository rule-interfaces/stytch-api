import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Users {
    public struct Email: Sendable {
        package let contract: StytchContracts.API
        package let emailId: String
    }
}

extension Stytch.Path.Users {
    public func email(_ emailId: String) -> Stytch.Path.Users.Email { .init(contract: contract, emailId: emailId) }
}

extension Stytch.Path.Users.Email {
    public func delete() async throws(Stytch.Failure) -> Stytch.UserDeleteEmailResponse { try await self.contract.users.emails.delete(emailId: self.emailId) }
}
