public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts1.B2b.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jwks: Jwks.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String) async throws(Stytch.Failure) -> Stytch.B2BSessionGetJWKSResponse
        }
    }
}

extension StytchContracts1.B2b.Sessions.Jwks: HTTP.Interface {}

extension StytchContracts1.B2b.Sessions.Jwks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/sessions/jwks"
        \.projectId
    }
}
