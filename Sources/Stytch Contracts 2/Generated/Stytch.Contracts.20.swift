public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts2.Sessions.Authenticate { get }
            var revoke: StytchContracts2.Sessions.Revoke { get }
            var migrate: StytchContracts2.Sessions.Migrate { get }
            var exchangeAccessToken: StytchContracts2.Sessions.ExchangeAccessToken { get }
            var jwks: StytchContracts2.Sessions.Jwks { get }
            var attest: StytchContracts2.Sessions.Attest { get }
            func get(_ query: StytchContracts2.Sessions.Request.GetQuery) async throws(Stytch.Failure) -> Stytch.SessionGetResponse
        }
    }
}

extension StytchContracts2.Sessions: HTTP.Interface {}

extension StytchContracts2.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sessions"
        HTTP.Query.form(StytchContracts2.Sessions.Request.GetQuery.self)
    }
}

extension StytchContracts2.Sessions {
    public enum Request {}
}

extension StytchContracts2.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}
