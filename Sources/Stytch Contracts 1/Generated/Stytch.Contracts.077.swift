public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Otps.Sms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Otps.Sms.Send.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BOTPSMSSendResponse
        }
    }
}

extension StytchContracts1.B2b.Otps.Sms.Send: HTTP.Interface {}

extension StytchContracts1.B2b.Otps.Sms.Send.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/otps/sms/send"
        HTTP.Body.json(StytchContracts1.B2b.Otps.Sms.Send.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Otps.Sms.Send {
    public enum Request {}
}

extension StytchContracts1.B2b.Otps.Sms.Send.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var memberId: String
        public var mfaPhoneNumber: String?
        public var locale: StytchContracts1.B2b.Otps.Sms.Send.Request.Create.Locale?
        public var intermediateSessionToken: String?
        public var sessionToken: String?
        public var sessionJwt: String?

        public init(
            organizationId: String,
            memberId: String,
            mfaPhoneNumber: String? = nil,
            locale: StytchContracts1.B2b.Otps.Sms.Send.Request.Create.Locale? = nil,
            intermediateSessionToken: String? = nil,
            sessionToken: String? = nil,
            sessionJwt: String? = nil
        ) {
            self.organizationId = organizationId
            self.memberId = memberId
            self.mfaPhoneNumber = mfaPhoneNumber
            self.locale = locale
            self.intermediateSessionToken = intermediateSessionToken
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
        }
    }
}

extension StytchContracts1.B2b.Otps.Sms.Send.Request.Create.Locale {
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

extension StytchContracts1.B2b.Otps.Sms.Send.Request.Create {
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
