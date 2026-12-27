public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Passwords.Session {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Passwords.Session.Reset.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BPasswordsSessionResetResponse
        }
    }
}

extension StytchContracts1.B2b.Passwords.Session.Reset: HTTP.Interface {}

extension StytchContracts1.B2b.Passwords.Session.Reset.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/passwords/session/reset"
        HTTP.Body.json(StytchContracts1.B2b.Passwords.Session.Reset.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Passwords.Session.Reset {
    public enum Request {}
}

extension StytchContracts1.B2b.Passwords.Session.Reset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var password: String
        public var sessionToken: String?
        public var sessionJwt: String?
        public var sessionDurationMinutes: Int32?
        public var sessionCustomClaims: JSON?
        public var locale: StytchContracts1.B2b.Passwords.Session.Reset.Request.Create.Locale?
        public var telemetryId: String?

        public init(
            organizationId: String,
            password: String,
            sessionToken: String? = nil,
            sessionJwt: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionCustomClaims: JSON? = nil,
            locale: StytchContracts1.B2b.Passwords.Session.Reset.Request.Create.Locale? = nil,
            telemetryId: String? = nil
        ) {
            self.organizationId = organizationId
            self.password = password
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionCustomClaims = sessionCustomClaims
            self.locale = locale
            self.telemetryId = telemetryId
        }
    }
}

extension StytchContracts1.B2b.Passwords.Session.Reset.Request.Create.Locale {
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

extension StytchContracts1.B2b.Passwords.Session.Reset.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}
