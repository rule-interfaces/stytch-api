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

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts1.B2b.Sessions.Authenticate { get }
            var revoke: StytchContracts1.B2b.Sessions.Revoke { get }
            var exchange: StytchContracts1.B2b.Sessions.Exchange { get }
            var exchangeAccessToken: StytchContracts1.B2b.Sessions.ExchangeAccessToken { get }
            var attest: StytchContracts1.B2b.Sessions.Attest { get }
            var migrate: StytchContracts1.B2b.Sessions.Migrate { get }
            var jwks: StytchContracts1.B2b.Sessions.Jwks { get }
            func get(_ query: StytchContracts1.B2b.Sessions.Request.GetQuery) async throws(Stytch.Failure) -> Stytch.B2BSessionGetResponse
        }
    }
}

extension StytchContracts1.B2b.Sessions: HTTP.Interface {}

extension StytchContracts1.B2b.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/sessions"
        HTTP.Query.form(StytchContracts1.B2b.Sessions.Request.GetQuery.self)
    }
}

extension StytchContracts1.B2b.Sessions {
    public enum Request {}
}

extension StytchContracts1.B2b.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String
        public var memberId: String

        public init(organizationId: String, memberId: String) {
            self.organizationId = organizationId
            self.memberId = memberId
        }
    }
}
