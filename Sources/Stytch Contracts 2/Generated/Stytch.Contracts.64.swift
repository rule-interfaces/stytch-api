public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Passwords.ExistingPassword {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Passwords.ExistingPassword.Reset.Request.Create) async throws(Stytch.Failure) -> Stytch.PasswordsExistingPasswordResetResponse
        }
    }
}

extension StytchContracts2.Passwords.ExistingPassword.Reset: HTTP.Interface {}

extension StytchContracts2.Passwords.ExistingPassword.Reset.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/passwords/existing_password/reset"
        HTTP.Body.json(StytchContracts2.Passwords.ExistingPassword.Reset.Request.Create.self)
    }
}

extension StytchContracts2.Passwords.ExistingPassword.Reset {
    public enum Request {}
}

extension StytchContracts2.Passwords.ExistingPassword.Reset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var existingPassword: String
        public var newPassword: String
        public var sessionToken: String?
        public var sessionDurationMinutes: Int32?
        public var sessionJwt: String?
        public var sessionCustomClaims: JSON?
        public var telemetryId: String?

        public init(
            email: String,
            existingPassword: String,
            newPassword: String,
            sessionToken: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionJwt: String? = nil,
            sessionCustomClaims: JSON? = nil,
            telemetryId: String? = nil
        ) {
            self.email = email
            self.existingPassword = existingPassword
            self.newPassword = newPassword
            self.sessionToken = sessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionJwt = sessionJwt
            self.sessionCustomClaims = sessionCustomClaims
            self.telemetryId = telemetryId
        }
    }
}
