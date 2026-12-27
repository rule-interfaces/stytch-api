public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts2.Webauthn {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func get(userId: String, domain: String) async throws(Stytch.Failure) -> Stytch.WebAuthnListCredentialsResponse
        }
    }
}

extension StytchContracts2.Webauthn.Credentials: HTTP.Interface {}

extension StytchContracts2.Webauthn.Credentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/webauthn/credentials"
        \.userId
        \.domain
    }
}
