public import JSON
public import Stytch_Contracts_1

extension Stytch.Path.B2b.Sso.Saml.Item {
    public struct Connection: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
    }
}

extension Stytch.Path.B2b.Sso.Saml.Item {
    public func connection(_ connectionId: String) -> Stytch.Path.B2b.Sso.Saml.Item.Connection { .init(contract: contract, organizationId: organizationId, connectionId: connectionId) }
}

extension Stytch.Path.B2b.Sso.Saml.Item.Connection {
    public func update(
        idpEntityId: String? = nil,
        displayName: String? = nil,
        attributeMapping: JSON? = nil,
        x509Certificate: String? = nil,
        idpSsoUrl: String? = nil,
        samlConnectionImplicitRoleAssignments: [Stytch.SAMLConnectionImplicitRoleAssignment]? = nil,
        samlGroupImplicitRoleAssignments: [Stytch.SAMLGroupImplicitRoleAssignment]? = nil,
        alternativeAudienceUri: String? = nil,
        identityProvider: StytchContracts1.B2b.Sso.Saml.Connections.Request.Update.IdentityProvider? = nil,
        signingPrivateKey: String? = nil,
        nameidFormat: String? = nil,
        alternativeAcsUrl: String? = nil,
        idpInitiatedAuthDisabled: Bool? = nil,
        samlEncryptionPrivateKey: String? = nil,
        allowGatewayCallback: Bool? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.SSOSAMLUpdateConnectionResponse {
        try await self.contract.b2b.sso.saml.connections.update(
            organizationId: self.organizationId,
            connectionId: self.connectionId,
            StytchContracts1.B2b.Sso.Saml.Connections.Request.UpdateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Sso.Saml.Connections.Request.Update(
                idpEntityId: idpEntityId,
                displayName: displayName,
                attributeMapping: attributeMapping,
                x509Certificate: x509Certificate,
                idpSsoUrl: idpSsoUrl,
                samlConnectionImplicitRoleAssignments: samlConnectionImplicitRoleAssignments,
                samlGroupImplicitRoleAssignments: samlGroupImplicitRoleAssignments,
                alternativeAudienceUri: alternativeAudienceUri,
                identityProvider: identityProvider,
                signingPrivateKey: signingPrivateKey,
                nameidFormat: nameidFormat,
                alternativeAcsUrl: alternativeAcsUrl,
                idpInitiatedAuthDisabled: idpInitiatedAuthDisabled,
                samlEncryptionPrivateKey: samlEncryptionPrivateKey,
                allowGatewayCallback: allowGatewayCallback
            )
        )
    }
}
