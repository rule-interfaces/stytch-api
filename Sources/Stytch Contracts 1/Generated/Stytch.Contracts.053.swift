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
    public struct Recover: Recover.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.RecoveryCodes.Recover.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BRecoveryCodesRecoverResponse
        }
    }
}

extension StytchContracts1.B2b.RecoveryCodes.Recover: HTTP.Interface {}

extension StytchContracts1.B2b.RecoveryCodes.Recover.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/recovery_codes/recover"
        HTTP.Body.json(StytchContracts1.B2b.RecoveryCodes.Recover.Request.Create.self)
    }
}

extension StytchContracts1.B2b.RecoveryCodes.Recover {
    public enum Request {}
}

extension StytchContracts1.B2b.RecoveryCodes.Recover.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var memberId: String
        public var recoveryCode: String
        public var intermediateSessionToken: String?
        public var sessionToken: String?
        public var sessionJwt: String?
        public var sessionDurationMinutes: Int32?
        public var sessionCustomClaims: JSON?
        public var telemetryId: String?

        public init(
            organizationId: String,
            memberId: String,
            recoveryCode: String,
            intermediateSessionToken: String? = nil,
            sessionToken: String? = nil,
            sessionJwt: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionCustomClaims: JSON? = nil,
            telemetryId: String? = nil
        ) {
            self.organizationId = organizationId
            self.memberId = memberId
            self.recoveryCode = recoveryCode
            self.intermediateSessionToken = intermediateSessionToken
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionCustomClaims = sessionCustomClaims
            self.telemetryId = telemetryId
        }
    }
}
