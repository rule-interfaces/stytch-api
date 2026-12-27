public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.MagicLinks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.MagicLinks.Authenticate.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BMagicAuthenticateResponse
        }
    }
}

extension StytchContracts1.B2b.MagicLinks.Authenticate: HTTP.Interface {}

extension StytchContracts1.B2b.MagicLinks.Authenticate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/magic_links/authenticate"
        HTTP.Body.json(StytchContracts1.B2b.MagicLinks.Authenticate.Request.Create.self)
    }
}

extension StytchContracts1.B2b.MagicLinks.Authenticate {
    public enum Request {}
}

extension StytchContracts1.B2b.MagicLinks.Authenticate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var magicLinksToken: String
        public var pkceCodeVerifier: String?
        public var sessionToken: String?
        public var sessionJwt: String?
        public var sessionDurationMinutes: Int32?
        public var sessionCustomClaims: JSON?
        public var locale: StytchContracts1.B2b.MagicLinks.Authenticate.Request.Create.Locale?
        public var intermediateSessionToken: String?
        public var telemetryId: String?

        public init(
            magicLinksToken: String,
            pkceCodeVerifier: String? = nil,
            sessionToken: String? = nil,
            sessionJwt: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionCustomClaims: JSON? = nil,
            locale: StytchContracts1.B2b.MagicLinks.Authenticate.Request.Create.Locale? = nil,
            intermediateSessionToken: String? = nil,
            telemetryId: String? = nil
        ) {
            self.magicLinksToken = magicLinksToken
            self.pkceCodeVerifier = pkceCodeVerifier
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionCustomClaims = sessionCustomClaims
            self.locale = locale
            self.intermediateSessionToken = intermediateSessionToken
            self.telemetryId = telemetryId
        }
    }
}

extension StytchContracts1.B2b.MagicLinks.Authenticate.Request.Create.Locale {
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

extension StytchContracts1.B2b.MagicLinks.Authenticate.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}
