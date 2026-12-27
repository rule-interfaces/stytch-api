import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Projects {
    public struct Metrics: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Projects {
    public var metrics: Stytch.Path.Projects.Metrics { .init(contract: contract) }
}

extension Stytch.Path.Projects.Metrics {
    public func get() async throws(Stytch.Failure) -> Stytch.ProjectMetricsResponse { try await self.contract.projects.metrics.get() }
}
