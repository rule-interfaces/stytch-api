import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Email {
    public struct Risk: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Email {
    public var risk: Stytch.Path.Email.Risk { .init(contract: contract) }
}

extension Stytch.Path.Email.Risk {
    public func create(emailAddress: String) async throws(Stytch.Failure) -> Stytch.FraudEmailRiskResponse {
        try await self.contract.email.risk.create(StytchContracts2.Email.Risk.Request.Create(emailAddress: emailAddress))
    }
}
