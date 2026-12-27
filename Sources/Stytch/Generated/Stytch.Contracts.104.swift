import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Passwords {
    public struct StrengthCheck: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords {
    public var strengthCheck: Stytch.Path.B2b.Passwords.StrengthCheck { .init(contract: contract) }
}

extension Stytch.Path.B2b.Passwords.StrengthCheck {
    public func create(password: String, emailAddress: String? = nil) async throws(Stytch.Failure) -> Stytch.B2BPasswordStrengthCheckResponse {
        try await self.contract.b2b.passwords.strengthCheck.create(StytchContracts1.B2b.Passwords.StrengthCheck.Request.Create(password: password, emailAddress: emailAddress))
    }
}
