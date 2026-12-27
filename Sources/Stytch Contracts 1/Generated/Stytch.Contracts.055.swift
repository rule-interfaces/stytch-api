public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecoveryCodes: RecoveryCodes.Interface, Sendable {
        public protocol Interface {
            var recover: StytchContracts1.B2b.RecoveryCodes.Recover { get }
            var rotate: StytchContracts1.B2b.RecoveryCodes.Rotate { get }
            func get(organizationId: String, memberId: String) async throws(Stytch.Failure) -> Stytch.B2BRecoveryCodesGetResponse
        }
    }
}

extension StytchContracts1.B2b.RecoveryCodes: HTTP.Interface {}

extension StytchContracts1.B2b.RecoveryCodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/recovery_codes"
        \.organizationId
        \.memberId
    }
}
