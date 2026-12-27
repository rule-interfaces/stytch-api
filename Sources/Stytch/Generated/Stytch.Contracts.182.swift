public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.VerdictReasons {
    public struct Override: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.VerdictReasons {
    public var override: Stytch.Path.VerdictReasons.Override { .init(contract: contract) }
}

extension Stytch.Path.VerdictReasons.Override {
    public func create(
        verdictReason: String,
        overrideAction: StytchContracts2.VerdictReasons.Override.Request.Create.OverrideAction,
        overrideDescription: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.FraudVerdictReasonsOverrideResponse {
        try await self.contract.verdictReasons.override.create(
            StytchContracts2.VerdictReasons.Override.Request.Create(verdictReason: verdictReason, overrideAction: overrideAction, overrideDescription: overrideDescription)
        )
    }
}
