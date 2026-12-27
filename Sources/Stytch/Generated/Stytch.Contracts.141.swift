import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sso.Item {
    public struct Connection: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Sso.Item {
    public func connection(_ connectionId: String) -> Stytch.Path.B2b.Sso.Item.Connection { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}

extension Stytch.Path.B2b.Sso.Item.Connection {
    public func delete(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.SSODeleteConnectionResponse {
        try await self.contract.b2b.sso.connections.delete(
            organizationId: self.organizationId,
            connectionId: self.connectionId,
            StytchContracts1.B2b.Sso.Connections.Request.DeleteHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }
}
