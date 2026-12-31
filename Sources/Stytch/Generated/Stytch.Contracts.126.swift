public import Stytch_Contracts_1

extension Stytch.Path.B2b.Sso.Saml {
    public struct Item: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Sso.Saml {
    public func callAsFunction(_ organizationId: String) -> Stytch.Path.B2b.Sso.Saml.Item { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Sso.Saml.Item {
    public func create(
        displayName: String? = nil,
        identityProvider: StytchContracts1.B2b.Sso.Saml.Request.Create.IdentityProvider? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.SSOSAMLCreateConnectionResponse {
        try await self.contract.b2b.sso.saml.create(
            organizationId: self.organizationId,
            StytchContracts1.B2b.Sso.Saml.Request.CreateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Sso.Saml.Request.Create(displayName: displayName, identityProvider: identityProvider)
        )
    }
}
