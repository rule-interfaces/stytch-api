public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Impersonation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Impersonation.Authenticate.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BImpersonationAuthenticateResponse
        }
    }
}

extension StytchContracts1.B2b.Impersonation.Authenticate: HTTP.Interface {}

extension StytchContracts1.B2b.Impersonation.Authenticate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/impersonation/authenticate"
        HTTP.Body.json(StytchContracts1.B2b.Impersonation.Authenticate.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Impersonation.Authenticate {
    public enum Request {}
}

extension StytchContracts1.B2b.Impersonation.Authenticate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var impersonationToken: String

        public init(impersonationToken: String) {
            self.impersonationToken = impersonationToken
        }
    }
}
