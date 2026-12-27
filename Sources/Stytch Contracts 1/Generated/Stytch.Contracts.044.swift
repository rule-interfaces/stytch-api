public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attest: Attest.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Sessions.Attest.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BSessionAttestResponse
        }
    }
}

extension StytchContracts1.B2b.Sessions.Attest: HTTP.Interface {}

extension StytchContracts1.B2b.Sessions.Attest.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/sessions/attest"
        HTTP.Body.json(StytchContracts1.B2b.Sessions.Attest.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Sessions.Attest {
    public enum Request {}
}

extension StytchContracts1.B2b.Sessions.Attest.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var profileId: String
        public var token: String
        public var organizationId: String?
        public var sessionDurationMinutes: Int32?
        public var sessionCustomClaims: JSON?
        public var sessionToken: String?
        public var sessionJwt: String?
        public var telemetryId: String?

        public init(
            profileId: String,
            token: String,
            organizationId: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionCustomClaims: JSON? = nil,
            sessionToken: String? = nil,
            sessionJwt: String? = nil,
            telemetryId: String? = nil
        ) {
            self.profileId = profileId
            self.token = token
            self.organizationId = organizationId
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionCustomClaims = sessionCustomClaims
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.telemetryId = telemetryId
        }
    }
}
