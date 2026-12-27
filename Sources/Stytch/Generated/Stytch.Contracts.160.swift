import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Users {
    public struct OauthUserRegistration: Sendable {
        package let contract: StytchContracts.API
        package let oauthUserRegistrationId: String
    }
}

extension Stytch.Path.Users {
    public func oauthUserRegistration(_ oauthUserRegistrationId: String) -> Stytch.Path.Users.OauthUserRegistration { .init(contract: contract, oauthUserRegistrationId: oauthUserRegistrationId) }
}

extension Stytch.Path.Users.OauthUserRegistration {
    public func delete() async throws(Stytch.Failure) -> Stytch.UserDeleteOAuthRegistrationResponse {
        try await self.contract.users.oauth.delete(oauthUserRegistrationId: self.oauthUserRegistrationId)
    }
}
