public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate {
    public struct Complete: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate {
    public var complete: Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate.Complete { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}

extension Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate.Complete {
    public func create(
        _ headers: StytchContracts1.B2b.Scim.Connection.Rotate.Complete.Request.CreateHeaders,
        _ request: JSON
    ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionRotateCompleteResponse {
        try await self.contract.b2b.scim.connection.rotate.complete.create(organizationId: self.organizationId, connectionId: self.connectionId, headers, request)
    }
}
