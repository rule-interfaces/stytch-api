public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Passwords.Email.Reset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Passwords.Email.Reset.Start.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BPasswordsEmailResetStartResponse
        }
    }
}

extension StytchContracts1.B2b.Passwords.Email.Reset.Start: HTTP.Interface {}

extension StytchContracts1.B2b.Passwords.Email.Reset.Start.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/passwords/email/reset/start"
        HTTP.Body.json(StytchContracts1.B2b.Passwords.Email.Reset.Start.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Passwords.Email.Reset.Start {
    public enum Request {}
}

extension StytchContracts1.B2b.Passwords.Email.Reset.Start.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var emailAddress: String
        public var resetPasswordRedirectUrl: String?
        public var resetPasswordExpirationMinutes: Int32?
        public var codeChallenge: String?
        public var loginRedirectUrl: String?
        public var locale: StytchContracts1.B2b.Passwords.Email.Reset.Start.Request.Create.Locale?
        public var resetPasswordTemplateId: String?
        public var verifyEmailTemplateId: String?

        public init(
            organizationId: String,
            emailAddress: String,
            resetPasswordRedirectUrl: String? = nil,
            resetPasswordExpirationMinutes: Int32? = nil,
            codeChallenge: String? = nil,
            loginRedirectUrl: String? = nil,
            locale: StytchContracts1.B2b.Passwords.Email.Reset.Start.Request.Create.Locale? = nil,
            resetPasswordTemplateId: String? = nil,
            verifyEmailTemplateId: String? = nil
        ) {
            self.organizationId = organizationId
            self.emailAddress = emailAddress
            self.resetPasswordRedirectUrl = resetPasswordRedirectUrl
            self.resetPasswordExpirationMinutes = resetPasswordExpirationMinutes
            self.codeChallenge = codeChallenge
            self.loginRedirectUrl = loginRedirectUrl
            self.locale = locale
            self.resetPasswordTemplateId = resetPasswordTemplateId
            self.verifyEmailTemplateId = verifyEmailTemplateId
        }
    }
}

extension StytchContracts1.B2b.Passwords.Email.Reset.Start.Request.Create.Locale {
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

extension StytchContracts1.B2b.Passwords.Email.Reset.Start.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}
