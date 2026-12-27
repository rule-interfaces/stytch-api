public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Passwords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Passwords.Authenticate.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BPasswordAuthenticateResponse
        }
    }
}

extension StytchContracts1.B2b.Passwords.Authenticate: HTTP.Interface {}

extension StytchContracts1.B2b.Passwords.Authenticate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/passwords/authenticate"
        HTTP.Body.json(StytchContracts1.B2b.Passwords.Authenticate.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Passwords.Authenticate {
    public enum Request {}
}

extension StytchContracts1.B2b.Passwords.Authenticate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var emailAddress: String
        public var password: String
        public var sessionToken: String?
        public var sessionDurationMinutes: Int32?
        public var sessionJwt: String?
        public var sessionCustomClaims: JSON?
        public var locale: StytchContracts1.B2b.Passwords.Authenticate.Request.Create.Locale?
        public var intermediateSessionToken: String?
        public var telemetryId: String?

        public init(
            organizationId: String,
            emailAddress: String,
            password: String,
            sessionToken: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionJwt: String? = nil,
            sessionCustomClaims: JSON? = nil,
            locale: StytchContracts1.B2b.Passwords.Authenticate.Request.Create.Locale? = nil,
            intermediateSessionToken: String? = nil,
            telemetryId: String? = nil
        ) {
            self.organizationId = organizationId
            self.emailAddress = emailAddress
            self.password = password
            self.sessionToken = sessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionJwt = sessionJwt
            self.sessionCustomClaims = sessionCustomClaims
            self.locale = locale
            self.intermediateSessionToken = intermediateSessionToken
            self.telemetryId = telemetryId
        }
    }
}

extension StytchContracts1.B2b.Passwords.Authenticate.Request.Create.Locale {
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

extension StytchContracts1.B2b.Passwords.Authenticate.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}
