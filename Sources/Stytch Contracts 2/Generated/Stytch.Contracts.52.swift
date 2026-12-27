public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.MagicLinks.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.MagicLinks.Email.Send.Request.Create) async throws(Stytch.Failure) -> Stytch.MagicLinksEmailSendResponse
        }
    }
}

extension StytchContracts2.MagicLinks.Email.Send: HTTP.Interface {}

extension StytchContracts2.MagicLinks.Email.Send.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/magic_links/email/send"
        HTTP.Body.json(StytchContracts2.MagicLinks.Email.Send.Request.Create.self)
    }
}

extension StytchContracts2.MagicLinks.Email.Send {
    public enum Request {}
}

extension StytchContracts2.MagicLinks.Email.Send.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var loginTemplateId: String?
        public var attributes: Stytch.Attributes?
        public var loginMagicLinkUrl: String?
        public var signupMagicLinkUrl: String?
        public var loginExpirationMinutes: Int32?
        public var signupExpirationMinutes: Int32?
        public var codeChallenge: String?
        public var userId: String?
        public var sessionToken: String?
        public var sessionJwt: String?
        public var locale: StytchContracts2.MagicLinks.Email.Send.Request.Create.Locale?
        public var signupTemplateId: String?

        public init(
            email: String,
            loginTemplateId: String? = nil,
            attributes: Stytch.Attributes? = nil,
            loginMagicLinkUrl: String? = nil,
            signupMagicLinkUrl: String? = nil,
            loginExpirationMinutes: Int32? = nil,
            signupExpirationMinutes: Int32? = nil,
            codeChallenge: String? = nil,
            userId: String? = nil,
            sessionToken: String? = nil,
            sessionJwt: String? = nil,
            locale: StytchContracts2.MagicLinks.Email.Send.Request.Create.Locale? = nil,
            signupTemplateId: String? = nil
        ) {
            self.email = email
            self.loginTemplateId = loginTemplateId
            self.attributes = attributes
            self.loginMagicLinkUrl = loginMagicLinkUrl
            self.signupMagicLinkUrl = signupMagicLinkUrl
            self.loginExpirationMinutes = loginExpirationMinutes
            self.signupExpirationMinutes = signupExpirationMinutes
            self.codeChallenge = codeChallenge
            self.userId = userId
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.locale = locale
            self.signupTemplateId = signupTemplateId
        }
    }
}

extension StytchContracts2.MagicLinks.Email.Send.Request.Create.Locale {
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

extension StytchContracts2.MagicLinks.Email.Send.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}
