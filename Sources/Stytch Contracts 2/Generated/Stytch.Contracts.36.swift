public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Risk: Risk.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Email.Risk.Request.Create) async throws(Stytch.Failure) -> Stytch.FraudEmailRiskResponse
        }
    }
}

extension StytchContracts2.Email.Risk: HTTP.Interface {}

extension StytchContracts2.Email.Risk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/email/risk"
        HTTP.Body.json(StytchContracts2.Email.Risk.Request.Create.self)
        HTTP.Target.Origin("https://telemetry.stytch.com")
    }
}

extension StytchContracts2.Email.Risk {
    public enum Request {}
}

extension StytchContracts2.Email.Risk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String

        public init(emailAddress: String) {
            self.emailAddress = emailAddress
        }
    }
}
