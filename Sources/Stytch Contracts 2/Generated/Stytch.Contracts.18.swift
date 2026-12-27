public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts2.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jwks: Jwks.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String) async throws(Stytch.Failure) -> Stytch.SessionGetJWKSResponse
        }
    }
}

extension StytchContracts2.Sessions.Jwks: HTTP.Interface {}

extension StytchContracts2.Sessions.Jwks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sessions/jwks"
        \.projectId
    }
}
