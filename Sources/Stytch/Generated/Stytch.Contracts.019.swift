public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate {
    public struct Cancel: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate {
    public var cancel: Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate.Cancel { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}

extension Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate.Cancel {
    public func create(
        _ headers: StytchContracts1.B2b.Scim.Connection.Rotate.Cancel.Request.CreateHeaders,
        _ request: JSON
    ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionRotateCancelResponse {
        try await self.contract.b2b.scim.connection.rotate.cancel.create(organizationId: self.organizationId, connectionId: self.connectionId, headers, request)
    }
}
