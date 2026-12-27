public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExternalId: ExternalId.Interface, Sendable {
        public protocol Interface {
            func delete(userId: String) async throws(Stytch.Failure) -> Stytch.UserDeleteExternalIdResponse
        }
    }
}

extension StytchContracts2.Users.ExternalId: HTTP.Interface {}

extension StytchContracts2.Users.ExternalId.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except(
            "v1/users/biometric_registrations/{}",
            "v1/users/crypto_wallets/{}",
            "v1/users/emails/{}",
            "v1/users/oauth/{}",
            "v1/users/passwords/{}",
            "v1/users/phone_numbers/{}",
            "v1/users/totps/{}",
            "v1/users/webauthn_registrations/{}"
        )
        "v1/users"
        \.userId
        "external_id"
    }
}
