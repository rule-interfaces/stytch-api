import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sso {
    public struct Item: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Sso {
    public func callAsFunction(_ organizationId: String) -> Stytch.Path.B2b.Sso.Item { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Sso.Item {
    public func get(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.SSOGetConnectionsResponse {
        try await self.contract.b2b.sso.get(
            organizationId: self.organizationId,
            StytchContracts1.B2b.Sso.Request.GetHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }
}
