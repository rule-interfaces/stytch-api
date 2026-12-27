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
    public struct LoginOrSignup: LoginOrSignup.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Otps.Email.LoginOrSignup.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BOTPEmailLoginOrSignupResponse
        }
    }
}

extension StytchContracts1.B2b.Otps.Email.LoginOrSignup: HTTP.Interface {}

extension StytchContracts1.B2b.Otps.Email.LoginOrSignup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/otps/email/login_or_signup"
        HTTP.Body.json(StytchContracts1.B2b.Otps.Email.LoginOrSignup.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Otps.Email.LoginOrSignup {
    public enum Request {}
}

extension StytchContracts1.B2b.Otps.Email.LoginOrSignup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var emailAddress: String
        public var loginTemplateId: String?
        public var signupTemplateId: String?
        public var locale: StytchContracts1.B2b.Otps.Email.LoginOrSignup.Request.Create.Locale?
        public var loginExpirationMinutes: Int32?
        public var signupExpirationMinutes: Int32?

        public init(
            organizationId: String,
            emailAddress: String,
            loginTemplateId: String? = nil,
            signupTemplateId: String? = nil,
            locale: StytchContracts1.B2b.Otps.Email.LoginOrSignup.Request.Create.Locale? = nil,
            loginExpirationMinutes: Int32? = nil,
            signupExpirationMinutes: Int32? = nil
        ) {
            self.organizationId = organizationId
            self.emailAddress = emailAddress
            self.loginTemplateId = loginTemplateId
            self.signupTemplateId = signupTemplateId
            self.locale = locale
            self.loginExpirationMinutes = loginExpirationMinutes
            self.signupExpirationMinutes = signupExpirationMinutes
        }
    }
}

extension StytchContracts1.B2b.Otps.Email.LoginOrSignup.Request.Create.Locale {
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

extension StytchContracts1.B2b.Otps.Email.LoginOrSignup.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}
