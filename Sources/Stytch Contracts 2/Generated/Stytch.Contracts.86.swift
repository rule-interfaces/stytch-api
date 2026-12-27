public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Totps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecoveryCodes: RecoveryCodes.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Totps.RecoveryCodes.Request.Create) async throws(Stytch.Failure) -> Stytch.TOTPRecoveryCodesResponse
        }
    }
}

extension StytchContracts2.Totps.RecoveryCodes: HTTP.Interface {}

extension StytchContracts2.Totps.RecoveryCodes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/totps/recovery_codes"
        HTTP.Body.json(StytchContracts2.Totps.RecoveryCodes.Request.Create.self)
    }
}

extension StytchContracts2.Totps.RecoveryCodes {
    public enum Request {}
}

extension StytchContracts2.Totps.RecoveryCodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}
