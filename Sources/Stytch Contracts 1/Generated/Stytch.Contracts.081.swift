public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Otps.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Otps.Email.Authenticate.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BOTPEmailAuthenticateResponse
        }
    }
}

extension StytchContracts1.B2b.Otps.Email.Authenticate: HTTP.Interface {}

extension StytchContracts1.B2b.Otps.Email.Authenticate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/otps/email/authenticate"
        HTTP.Body.json(StytchContracts1.B2b.Otps.Email.Authenticate.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Otps.Email.Authenticate {
    public enum Request {}
}

extension StytchContracts1.B2b.Otps.Email.Authenticate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var emailAddress: String
        public var code: String
        public var sessionToken: String?
        public var sessionJwt: String?
        public var intermediateSessionToken: String?
        public var sessionDurationMinutes: Int32?
        public var sessionCustomClaims: JSON?
        public var locale: StytchContracts1.B2b.Otps.Email.Authenticate.Request.Create.Locale?
        public var telemetryId: String?

        public init(
            organizationId: String,
            emailAddress: String,
            code: String,
            sessionToken: String? = nil,
            sessionJwt: String? = nil,
            intermediateSessionToken: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionCustomClaims: JSON? = nil,
            locale: StytchContracts1.B2b.Otps.Email.Authenticate.Request.Create.Locale? = nil,
            telemetryId: String? = nil
        ) {
            self.organizationId = organizationId
            self.emailAddress = emailAddress
            self.code = code
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.intermediateSessionToken = intermediateSessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionCustomClaims = sessionCustomClaims
            self.locale = locale
            self.telemetryId = telemetryId
        }
    }
}

extension StytchContracts1.B2b.Otps.Email.Authenticate.Request.Create.Locale {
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

extension StytchContracts1.B2b.Otps.Email.Authenticate.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}
