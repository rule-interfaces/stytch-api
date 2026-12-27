import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Passwords {
    public struct StrengthCheck: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Passwords {
    public var strengthCheck: Stytch.Path.Passwords.StrengthCheck { .init(contract: contract) }
}

extension Stytch.Path.Passwords.StrengthCheck {
    public func create(password: String, email: String? = nil) async throws(Stytch.Failure) -> Stytch.PasswordStrengthCheckResponse {
        try await self.contract.passwords.strengthCheck.create(StytchContracts2.Passwords.StrengthCheck.Request.Create(password: password, email: email))
    }
}
