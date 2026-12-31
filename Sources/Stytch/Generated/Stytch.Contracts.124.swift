public import JSON
public import Stytch_Contracts_1

extension Stytch.Path.B2b.Sso.Oidc.Item {
    public struct Connection: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Sso.Oidc.Item {
    public func connection(_ connectionId: String) -> Stytch.Path.B2b.Sso.Oidc.Item.Connection { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}

extension Stytch.Path.B2b.Sso.Oidc.Item.Connection {
    public func update(
        displayName: String? = nil,
        clientId: String? = nil,
        clientSecret: String? = nil,
        issuer: String? = nil,
        authorizationUrl: String? = nil,
        tokenUrl: String? = nil,
        userinfoUrl: String? = nil,
        jwksUrl: String? = nil,
        identityProvider: StytchContracts1.B2b.Sso.Oidc.Connections.Request.Update.IdentityProvider? = nil,
        customScopes: String? = nil,
        attributeMapping: JSON? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.SSOOIDCUpdateConnectionResponse {
        try await self.contract.b2b.sso.oidc.connections.update(
            organizationId: self.organizationId,
            connectionId: self.connectionId,
            StytchContracts1.B2b.Sso.Oidc.Connections.Request.UpdateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Sso.Oidc.Connections.Request.Update(
                displayName: displayName,
                clientId: clientId,
                clientSecret: clientSecret,
                issuer: issuer,
                authorizationUrl: authorizationUrl,
                tokenUrl: tokenUrl,
                userinfoUrl: userinfoUrl,
                jwksUrl: jwksUrl,
                identityProvider: identityProvider,
                customScopes: customScopes,
                attributeMapping: attributeMapping
            )
        )
    }
}
