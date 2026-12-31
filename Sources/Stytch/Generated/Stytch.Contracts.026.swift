import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item {
    public struct Metrics: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item {
    public var metrics: Stytch.Path.B2b.Organizations.Item.Metrics { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Organizations.Item.Metrics {
    public func get() async throws(Stytch.Failure) -> Stytch.OrganizationMetricsResponse { try await self.contract.b2b.organizations.metrics.get(organizationId: self.organizationId) }
}
