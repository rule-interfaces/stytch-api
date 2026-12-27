import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Idp.Oauth.Authorize {
    public struct Start: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Idp.Oauth.Authorize {
    public var start: Stytch.Path.Idp.Oauth.Authorize.Start { .init(contract: contract) }
}

extension Stytch.Path.Idp.Oauth.Authorize.Start {
    public func create(
        clientId: String,
        redirectUri: String,
        responseType: String,
        scopes: [String],
        userId: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        prompt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.IDPOAuthAuthorizeStartResponse {
        try await self.contract.idp.oauth.authorize.start.create(
            StytchContracts2.Idp.Oauth.Authorize.Start.Request.Create(
                clientId: clientId,
                redirectUri: redirectUri,
                responseType: responseType,
                scopes: scopes,
                userId: userId,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                prompt: prompt
            )
        )
    }
}
