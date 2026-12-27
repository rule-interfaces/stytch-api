public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate {
    public struct Start: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate {
    public var start: Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate.Start { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}

extension Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate.Start {
    public func create(
        _ headers: StytchContracts1.B2b.Scim.Connection.Rotate.Start.Request.CreateHeaders,
        _ request: JSON
    ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionRotateStartResponse {
        try await self.contract.b2b.scim.connection.rotate.start.create(organizationId: self.organizationId, connectionId: self.connectionId, headers, request)
    }
}
