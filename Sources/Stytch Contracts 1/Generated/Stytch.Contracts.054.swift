public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.RecoveryCodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.RecoveryCodes.Rotate.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BRecoveryCodesRotateResponse
        }
    }
}

extension StytchContracts1.B2b.RecoveryCodes.Rotate: HTTP.Interface {}

extension StytchContracts1.B2b.RecoveryCodes.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/recovery_codes/rotate"
        HTTP.Body.json(StytchContracts1.B2b.RecoveryCodes.Rotate.Request.Create.self)
    }
}

extension StytchContracts1.B2b.RecoveryCodes.Rotate {
    public enum Request {}
}

extension StytchContracts1.B2b.RecoveryCodes.Rotate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var memberId: String

        public init(organizationId: String, memberId: String) {
            self.organizationId = organizationId
            self.memberId = memberId
        }
    }
}
