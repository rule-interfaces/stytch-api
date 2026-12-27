public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            func delete(oauthUserRegistrationId: String) async throws(Stytch.Failure) -> Stytch.UserDeleteOAuthRegistrationResponse
        }
    }
}

extension StytchContracts2.Users.Oauth: HTTP.Interface {}

extension StytchContracts2.Users.Oauth.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users/oauth"
        \.oauthUserRegistrationId
    }
}
