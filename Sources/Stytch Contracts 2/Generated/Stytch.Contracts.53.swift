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
    public struct LoginOrCreate: LoginOrCreate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.MagicLinks.Email.LoginOrCreate.Request.Create) async throws(Stytch.Failure) -> Stytch.MagicLinksEmailLoginOrCreateResponse
        }
    }
}

extension StytchContracts2.MagicLinks.Email.LoginOrCreate: HTTP.Interface {}

extension StytchContracts2.MagicLinks.Email.LoginOrCreate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/magic_links/email/login_or_create"
        HTTP.Body.json(StytchContracts2.MagicLinks.Email.LoginOrCreate.Request.Create.self)
    }
}

extension StytchContracts2.MagicLinks.Email.LoginOrCreate {
    public enum Request {}
}

extension StytchContracts2.MagicLinks.Email.LoginOrCreate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var loginMagicLinkUrl: String?
        public var signupMagicLinkUrl: String?
        public var loginExpirationMinutes: Int32?
        public var signupExpirationMinutes: Int32?
        public var loginTemplateId: String?
        public var signupTemplateId: String?
        public var attributes: Stytch.Attributes?
        public var createUserAsPending: Bool?
        public var codeChallenge: String?
        public var locale: StytchContracts2.MagicLinks.Email.LoginOrCreate.Request.Create.Locale?

        public init(
            email: String,
            loginMagicLinkUrl: String? = nil,
            signupMagicLinkUrl: String? = nil,
            loginExpirationMinutes: Int32? = nil,
            signupExpirationMinutes: Int32? = nil,
            loginTemplateId: String? = nil,
            signupTemplateId: String? = nil,
            attributes: Stytch.Attributes? = nil,
            createUserAsPending: Bool? = nil,
            codeChallenge: String? = nil,
            locale: StytchContracts2.MagicLinks.Email.LoginOrCreate.Request.Create.Locale? = nil
        ) {
            self.email = email
            self.loginMagicLinkUrl = loginMagicLinkUrl
            self.signupMagicLinkUrl = signupMagicLinkUrl
            self.loginExpirationMinutes = loginExpirationMinutes
            self.signupExpirationMinutes = signupExpirationMinutes
            self.loginTemplateId = loginTemplateId
            self.signupTemplateId = signupTemplateId
            self.attributes = attributes
            self.createUserAsPending = createUserAsPending
            self.codeChallenge = codeChallenge
            self.locale = locale
        }
    }
}

extension StytchContracts2.MagicLinks.Email.LoginOrCreate.Request.Create.Locale {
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

extension StytchContracts2.MagicLinks.Email.LoginOrCreate.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}
