import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Idp.Oauth {
    public struct Authorize: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Idp.Oauth {
    public var authorize: Stytch.Path.Idp.Oauth.Authorize { .init(contract: contract) }
}

extension Stytch.Path.Idp.Oauth.Authorize {
    public func create(
        consentGranted: Bool,
        scopes: [String],
        clientId: String,
        redirectUri: String,
        responseType: String,
        userId: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        prompt: String? = nil,
        state: String? = nil,
        nonce: String? = nil,
        codeChallenge: String? = nil,
        resources: [String]? = nil
    ) async throws(Stytch.Failure) -> Stytch.IDPOAuthAuthorizeResponse {
        try await self.contract.idp.oauth.authorize.create(
            StytchContracts2.Idp.Oauth.Authorize.Request.Create(
                consentGranted: consentGranted,
                scopes: scopes,
                clientId: clientId,
                redirectUri: redirectUri,
                responseType: responseType,
                userId: userId,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                prompt: prompt,
                state: state,
                nonce: nonce,
                codeChallenge: codeChallenge,
                resources: resources
            )
        )
    }
}
