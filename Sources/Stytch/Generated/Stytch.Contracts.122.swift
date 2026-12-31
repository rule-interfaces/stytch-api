public import Stytch_Contracts_1

extension Stytch.Path.B2b.Sso.Oidc {
    public struct Item: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Sso.Oidc {
    public func callAsFunction(_ organizationId: String) -> Stytch.Path.B2b.Sso.Oidc.Item { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Sso.Oidc.Item {
    public func create(
        displayName: String? = nil,
        identityProvider: StytchContracts1.B2b.Sso.Oidc.Request.Create.IdentityProvider? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.SSOOIDCCreateConnectionResponse {
        try await self.contract.b2b.sso.oidc.create(
            organizationId: self.organizationId,
            StytchContracts1.B2b.Sso.Oidc.Request.CreateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Sso.Oidc.Request.Create(displayName: displayName, identityProvider: identityProvider)
        )
    }
}
