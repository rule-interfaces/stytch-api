public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Scim.Item {
    public struct Connection: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Scim.Item {
    public var connection: Stytch.Path.B2b.Scim.Item.Connection { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Scim.Item.Connection {
    public func get(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionGetResponse {
        try await self.contract.b2b.scim.connection.get(
            organizationId: self.organizationId,
            StytchContracts1.B2b.Scim.Connection.Request.GetHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }

    public func create(
        _ headers: StytchContracts1.B2b.Scim.Connection.Request.CreateHeaders,
        _ request: StytchContracts1.B2b.Scim.Connection.Request.Create
    ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionCreateResponse {
        try await self.contract.b2b.scim.connection.create(organizationId: self.organizationId, headers, request)
    }
}
