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
    public struct Totps: Totps.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts2.Totps.Authenticate { get }
            var recoveryCodes: StytchContracts2.Totps.RecoveryCodes { get }
            var recover: StytchContracts2.Totps.Recover { get }
            func create(_ request: StytchContracts2.Totps.Request.Create) async throws(Stytch.Failure) -> Stytch.TOTPCreateResponse
        }
    }
}

extension StytchContracts2.Totps: HTTP.Interface {}

extension StytchContracts2.Totps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/totps"
        HTTP.Body.json(StytchContracts2.Totps.Request.Create.self)
    }
}

extension StytchContracts2.Totps {
    public enum Request {}
}

extension StytchContracts2.Totps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var expirationMinutes: Int32?

        public init(userId: String, expirationMinutes: Int32? = nil) {
            self.userId = userId
            self.expirationMinutes = expirationMinutes
        }
    }
}
