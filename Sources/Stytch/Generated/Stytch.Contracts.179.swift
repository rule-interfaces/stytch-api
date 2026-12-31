import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Rules {
    public struct List: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Rules {
    public var list: Stytch.Path.Rules.List { .init(contract: contract) }
}

extension Stytch.Path.Rules.List {
    public func create(cursor: String? = nil, limit: Int32? = nil) async throws(Stytch.Failure) -> Stytch.FraudRulesListResponse {
        try await self.contract.rules.list.create(StytchContracts2.Rules.List.Request.Create(cursor: cursor, limit: limit))
    }
}
