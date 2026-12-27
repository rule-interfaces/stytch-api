public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Impersonation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Impersonation.Authenticate.Request.Create) async throws(Stytch.Failure) -> Stytch.ImpersonationAuthenticateResponse
        }
    }
}

extension StytchContracts2.Impersonation.Authenticate: HTTP.Interface {}

extension StytchContracts2.Impersonation.Authenticate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/impersonation/authenticate"
        HTTP.Body.json(StytchContracts2.Impersonation.Authenticate.Request.Create.self)
    }
}

extension StytchContracts2.Impersonation.Authenticate {
    public enum Request {}
}

extension StytchContracts2.Impersonation.Authenticate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var impersonationToken: String

        public init(impersonationToken: String) {
            self.impersonationToken = impersonationToken
        }
    }
}
