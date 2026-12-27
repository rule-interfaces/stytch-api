public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Passwords.ExistingPassword {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Passwords.ExistingPassword.Reset.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BPasswordsExistingPasswordResetResponse
        }
    }
}

extension StytchContracts1.B2b.Passwords.ExistingPassword.Reset: HTTP.Interface {}

extension StytchContracts1.B2b.Passwords.ExistingPassword.Reset.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/passwords/existing_password/reset"
        HTTP.Body.json(StytchContracts1.B2b.Passwords.ExistingPassword.Reset.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Passwords.ExistingPassword.Reset {
    public enum Request {}
}

extension StytchContracts1.B2b.Passwords.ExistingPassword.Reset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var existingPassword: String
        public var newPassword: String
        public var organizationId: String
        public var sessionToken: String?
        public var sessionDurationMinutes: Int32?
        public var sessionJwt: String?
        public var sessionCustomClaims: JSON?
        public var locale: StytchContracts1.B2b.Passwords.ExistingPassword.Reset.Request.Create.Locale?
        public var telemetryId: String?

        public init(
            emailAddress: String,
            existingPassword: String,
            newPassword: String,
            organizationId: String,
            sessionToken: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionJwt: String? = nil,
            sessionCustomClaims: JSON? = nil,
            locale: StytchContracts1.B2b.Passwords.ExistingPassword.Reset.Request.Create.Locale? = nil,
            telemetryId: String? = nil
        ) {
            self.emailAddress = emailAddress
            self.existingPassword = existingPassword
            self.newPassword = newPassword
            self.organizationId = organizationId
            self.sessionToken = sessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionJwt = sessionJwt
            self.sessionCustomClaims = sessionCustomClaims
            self.locale = locale
            self.telemetryId = telemetryId
        }
    }
}

extension StytchContracts1.B2b.Passwords.ExistingPassword.Reset.Request.Create.Locale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en": .en
            case "es": .es
            case "pt-br": .ptBr
            case "fr": .fr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .en: "en"
        case .es: "es"
        case .ptBr: "pt-br"
        case .fr: "fr"
        case .other(let value): value
        }
    }
}

extension StytchContracts1.B2b.Passwords.ExistingPassword.Reset.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}
