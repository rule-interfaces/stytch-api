public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Otps.Whatsapp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LoginOrCreate: LoginOrCreate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Otps.Whatsapp.LoginOrCreate.Request.Create) async throws(Stytch.Failure) -> Stytch.OTPWhatsAppLoginOrCreateResponse
        }
    }
}

extension StytchContracts2.Otps.Whatsapp.LoginOrCreate: HTTP.Interface {}

extension StytchContracts2.Otps.Whatsapp.LoginOrCreate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/otps/whatsapp/login_or_create"
        HTTP.Body.json(StytchContracts2.Otps.Whatsapp.LoginOrCreate.Request.Create.self)
    }
}

extension StytchContracts2.Otps.Whatsapp.LoginOrCreate {
    public enum Request {}
}

extension StytchContracts2.Otps.Whatsapp.LoginOrCreate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String
        public var expirationMinutes: Int32?
        public var attributes: Stytch.Attributes?
        public var createUserAsPending: Bool?
        public var locale: StytchContracts2.Otps.Whatsapp.LoginOrCreate.Request.Create.Locale?

        public init(
            phoneNumber: String,
            expirationMinutes: Int32? = nil,
            attributes: Stytch.Attributes? = nil,
            createUserAsPending: Bool? = nil,
            locale: StytchContracts2.Otps.Whatsapp.LoginOrCreate.Request.Create.Locale? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.expirationMinutes = expirationMinutes
            self.attributes = attributes
            self.createUserAsPending = createUserAsPending
            self.locale = locale
        }
    }
}

extension StytchContracts2.Otps.Whatsapp.LoginOrCreate.Request.Create.Locale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en": .en
            case "es": .es
            case "pt-br": .ptBr
            case "fr": .fr
            case "it": .it
            case "de-DE": .deDe
            case "zh-Hans": .zhHans
            case "ca-ES": .caEs
            case "ja": .ja
            case "ru": .ru
            case "nl": .nl
            case "pl": .pl
            case "tr": .tr
            case "fa": .fa
            case "vi": .vi
            case "cs": .cs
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
        case .it: "it"
        case .deDe: "de-DE"
        case .zhHans: "zh-Hans"
        case .caEs: "ca-ES"
        case .ja: "ja"
        case .ru: "ru"
        case .nl: "nl"
        case .pl: "pl"
        case .tr: "tr"
        case .fa: "fa"
        case .vi: "vi"
        case .cs: "cs"
        case .other(let value): value
        }
    }
}

extension StytchContracts2.Otps.Whatsapp.LoginOrCreate.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case it
        case deDe
        case zhHans
        case caEs
        case ja
        case ru
        case nl
        case pl
        case tr
        case fa
        case vi
        case cs
        case other(String)
    }
}
