public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Passwords.Email.Reset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Passwords.Email.Reset.Start.Request.Create) async throws(Stytch.Failure) -> Stytch.PasswordsEmailResetStartResponse
        }
    }
}

extension StytchContracts2.Passwords.Email.Reset.Start: HTTP.Interface {}

extension StytchContracts2.Passwords.Email.Reset.Start.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/passwords/email/reset/start"
        HTTP.Body.json(StytchContracts2.Passwords.Email.Reset.Start.Request.Create.self)
    }
}

extension StytchContracts2.Passwords.Email.Reset.Start {
    public enum Request {}
}

extension StytchContracts2.Passwords.Email.Reset.Start.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var resetPasswordRedirectUrl: String?
        public var resetPasswordExpirationMinutes: Int32?
        public var codeChallenge: String?
        public var attributes: Stytch.Attributes?
        public var loginRedirectUrl: String?
        public var locale: StytchContracts2.Passwords.Email.Reset.Start.Request.Create.Locale?
        public var resetPasswordTemplateId: String?

        public init(
            email: String,
            resetPasswordRedirectUrl: String? = nil,
            resetPasswordExpirationMinutes: Int32? = nil,
            codeChallenge: String? = nil,
            attributes: Stytch.Attributes? = nil,
            loginRedirectUrl: String? = nil,
            locale: StytchContracts2.Passwords.Email.Reset.Start.Request.Create.Locale? = nil,
            resetPasswordTemplateId: String? = nil
        ) {
            self.email = email
            self.resetPasswordRedirectUrl = resetPasswordRedirectUrl
            self.resetPasswordExpirationMinutes = resetPasswordExpirationMinutes
            self.codeChallenge = codeChallenge
            self.attributes = attributes
            self.loginRedirectUrl = loginRedirectUrl
            self.locale = locale
            self.resetPasswordTemplateId = resetPasswordTemplateId
        }
    }
}

extension StytchContracts2.Passwords.Email.Reset.Start.Request.Create.Locale {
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

extension StytchContracts2.Passwords.Email.Reset.Start.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}
