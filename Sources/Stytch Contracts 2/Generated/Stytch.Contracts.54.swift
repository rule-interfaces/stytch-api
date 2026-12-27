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
    public struct Invite: Invite.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.MagicLinks.Email.Invite.Request.Create) async throws(Stytch.Failure) -> Stytch.MagicLinksEmailInviteResponse
        }
    }
}

extension StytchContracts2.MagicLinks.Email.Invite: HTTP.Interface {}

extension StytchContracts2.MagicLinks.Email.Invite.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/magic_links/email/invite"
        HTTP.Body.json(StytchContracts2.MagicLinks.Email.Invite.Request.Create.self)
    }
}

extension StytchContracts2.MagicLinks.Email.Invite {
    public enum Request {}
}

extension StytchContracts2.MagicLinks.Email.Invite.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var inviteTemplateId: String?
        public var attributes: Stytch.Attributes?
        public var name: Stytch.Name?
        public var inviteMagicLinkUrl: String?
        public var inviteExpirationMinutes: Int32?
        public var locale: StytchContracts2.MagicLinks.Email.Invite.Request.Create.Locale?
        public var trustedMetadata: JSON?
        public var untrustedMetadata: JSON?

        public init(
            email: String,
            inviteTemplateId: String? = nil,
            attributes: Stytch.Attributes? = nil,
            name: Stytch.Name? = nil,
            inviteMagicLinkUrl: String? = nil,
            inviteExpirationMinutes: Int32? = nil,
            locale: StytchContracts2.MagicLinks.Email.Invite.Request.Create.Locale? = nil,
            trustedMetadata: JSON? = nil,
            untrustedMetadata: JSON? = nil
        ) {
            self.email = email
            self.inviteTemplateId = inviteTemplateId
            self.attributes = attributes
            self.name = name
            self.inviteMagicLinkUrl = inviteMagicLinkUrl
            self.inviteExpirationMinutes = inviteExpirationMinutes
            self.locale = locale
            self.trustedMetadata = trustedMetadata
            self.untrustedMetadata = untrustedMetadata
        }
    }
}

extension StytchContracts2.MagicLinks.Email.Invite.Request.Create.Locale {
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

extension StytchContracts2.MagicLinks.Email.Invite.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}
