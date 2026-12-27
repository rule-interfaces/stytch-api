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
    public struct Passwords: Passwords.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts2.Passwords.Authenticate { get }
            var strengthCheck: StytchContracts2.Passwords.StrengthCheck { get }
            var migrate: StytchContracts2.Passwords.Migrate { get }
            var email: StytchContracts2.Passwords.Email { get }
            var existingPassword: StytchContracts2.Passwords.ExistingPassword { get }
            var session: StytchContracts2.Passwords.Session { get }
            func create(_ request: StytchContracts2.Passwords.Request.Create) async throws(Stytch.Failure) -> Stytch.PasswordCreateResponse
        }
    }
}

extension StytchContracts2.Passwords: HTTP.Interface {}

extension StytchContracts2.Passwords.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/passwords"
        HTTP.Body.json(StytchContracts2.Passwords.Request.Create.self)
    }
}

extension StytchContracts2.Passwords {
    public enum Request {}
}

extension StytchContracts2.Passwords.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var password: String
        public var sessionDurationMinutes: Int32?
        public var sessionCustomClaims: JSON?
        public var trustedMetadata: JSON?
        public var untrustedMetadata: JSON?
        public var name: Stytch.Name?
        public var telemetryId: String?

        public init(
            email: String,
            password: String,
            sessionDurationMinutes: Int32? = nil,
            sessionCustomClaims: JSON? = nil,
            trustedMetadata: JSON? = nil,
            untrustedMetadata: JSON? = nil,
            name: Stytch.Name? = nil,
            telemetryId: String? = nil
        ) {
            self.email = email
            self.password = password
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionCustomClaims = sessionCustomClaims
            self.trustedMetadata = trustedMetadata
            self.untrustedMetadata = untrustedMetadata
            self.name = name
            self.telemetryId = telemetryId
        }
    }
}
