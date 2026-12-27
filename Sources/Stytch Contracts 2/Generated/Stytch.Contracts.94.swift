public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webauthn: Webauthn.Interface, Sendable {
        public protocol Interface {
            var register: StytchContracts2.Webauthn.Register { get }
            var authenticate: StytchContracts2.Webauthn.Authenticate { get }
            var credentials: StytchContracts2.Webauthn.Credentials { get }
            func update(webauthnRegistrationId: String, _ request: StytchContracts2.Webauthn.Request.Update) async throws(Stytch.Failure) -> Stytch.WebAuthnUpdateResponse
        }
    }
}

extension StytchContracts2.Webauthn: HTTP.Interface {}

extension StytchContracts2.Webauthn.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/webauthn"
        \.webauthnRegistrationId
        HTTP.Body.json(StytchContracts2.Webauthn.Request.Update.self)
    }
}

extension StytchContracts2.Webauthn {
    public enum Request {}
}

extension StytchContracts2.Webauthn.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
