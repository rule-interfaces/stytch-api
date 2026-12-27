import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sso.Saml.Item.Connection {
    public struct Certificate: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let connectionId: String
        package let certificateId: String
    }
}

extension Stytch.Path.B2b.Sso.Saml.Item.Connection {
    public func certificate(_ certificateId: String) -> Stytch.Path.B2b.Sso.Saml.Item.Connection.Certificate {
        .init(contract: contract, organizationId: organizationId, connectionId: connectionId, certificateId: certificateId)
    }
}

extension Stytch.Path.B2b.Sso.Saml.Item.Connection.Certificate {
    public func delete(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.SSOSAMLDeleteVerificationCertificateResponse {
        try await self.contract.b2b.sso.saml.connections.verificationCertificates.delete(
            organizationId: self.organizationId,
            connectionId: self.connectionId,
            certificateId: self.certificateId,
            StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates.Request.DeleteHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }
}
