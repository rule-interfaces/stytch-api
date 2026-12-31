import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.VerdictReasons {
    public struct List: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.VerdictReasons {
    public var list: Stytch.Path.VerdictReasons.List { .init(contract: contract) }
}

extension Stytch.Path.VerdictReasons.List {
    public func create(overridesOnly: Bool? = nil) async throws(Stytch.Failure) -> Stytch.FraudVerdictReasonsListResponse {
        try await self.contract.verdictReasons.list.create(StytchContracts2.VerdictReasons.List.Request.Create(overridesOnly: overridesOnly))
    }
}
