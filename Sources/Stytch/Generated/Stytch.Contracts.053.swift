import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Idp.Oauth.Authorize {
    public struct Start: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Idp.Oauth.Authorize {
    public var start: Stytch.Path.B2b.Idp.Oauth.Authorize.Start { .init(contract: contract) }
}

extension Stytch.Path.B2b.Idp.Oauth.Authorize.Start {
    public func create(
        clientId: String,
        redirectUri: String,
        responseType: String,
        scopes: [String],
        organizationId: String? = nil,
        memberId: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        prompt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BIDPOAuthAuthorizeStartResponse {
        try await self.contract.b2b.idp.oauth.authorize.start.create(
            StytchContracts1.B2b.Idp.Oauth.Authorize.Start.Request.Create(
                clientId: clientId,
                redirectUri: redirectUri,
                responseType: responseType,
                scopes: scopes,
                organizationId: organizationId,
                memberId: memberId,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                prompt: prompt
            )
        )
    }
}
