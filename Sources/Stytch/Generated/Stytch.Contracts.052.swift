import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Idp.Oauth {
    public struct Authorize: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Idp.Oauth {
    public var authorize: Stytch.Path.B2b.Idp.Oauth.Authorize { .init(contract: contract) }
}

extension Stytch.Path.B2b.Idp.Oauth.Authorize {
    public func create(
        consentGranted: Bool,
        scopes: [String],
        clientId: String,
        redirectUri: String,
        responseType: String,
        organizationId: String? = nil,
        memberId: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        prompt: String? = nil,
        state: String? = nil,
        nonce: String? = nil,
        codeChallenge: String? = nil,
        resources: [String]? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BIDPOAuthAuthorizeResponse {
        try await self.contract.b2b.idp.oauth.authorize.create(
            StytchContracts1.B2b.Idp.Oauth.Authorize.Request.Create(
                consentGranted: consentGranted,
                scopes: scopes,
                clientId: clientId,
                redirectUri: redirectUri,
                responseType: responseType,
                organizationId: organizationId,
                memberId: memberId,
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
