import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Oauth {
    public struct Attach: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Oauth {
    public var attach: Stytch.Path.Oauth.Attach { .init(contract: contract) }
}

extension Stytch.Path.Oauth.Attach {
    public func create(provider: String, userId: String? = nil, sessionToken: String? = nil, sessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.OAuthAttachResponse {
        try await self.contract.oauth.attach.create(StytchContracts2.Oauth.Attach.Request.Create(provider: provider, userId: userId, sessionToken: sessionToken, sessionJwt: sessionJwt))
    }
}
