import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.MagicLinks.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invite: Invite.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StytchContracts1.B2b.MagicLinks.Email.Invite.Request.CreateHeaders,
                _ request: StytchContracts1.B2b.MagicLinks.Email.Invite.Request.Create
            ) async throws(Stytch.Failure) -> Stytch.B2BMagicLinksEmailInviteResponse
        }
    }
}

extension StytchContracts1.B2b.MagicLinks.Email.Invite: HTTP.Interface {}

extension StytchContracts1.B2b.MagicLinks.Email.Invite.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/magic_links/email/invite"
        HTTP.Header.record(StytchContracts1.B2b.MagicLinks.Email.Invite.Request.CreateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.MagicLinks.Email.Invite.Request.Create.self)
    }
}

extension StytchContracts1.B2b.MagicLinks.Email.Invite {
    public enum Request {}
}

extension StytchContracts1.B2b.MagicLinks.Email.Invite.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.MagicLinks.Email.Invite.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var emailAddress: String
        public var inviteRedirectUrl: String?
        public var invitedByMemberId: String?
        public var name: String?
        public var trustedMetadata: JSON?
        public var untrustedMetadata: JSON?
        public var inviteTemplateId: String?
        public var locale: StytchContracts1.B2b.MagicLinks.Email.Invite.Request.Create.Locale?
        public var roles: [String]?
        public var inviteExpirationMinutes: Int32?

        public init(
            organizationId: String,
            emailAddress: String,
            inviteRedirectUrl: String? = nil,
            invitedByMemberId: String? = nil,
            name: String? = nil,
            trustedMetadata: JSON? = nil,
            untrustedMetadata: JSON? = nil,
            inviteTemplateId: String? = nil,
            locale: StytchContracts1.B2b.MagicLinks.Email.Invite.Request.Create.Locale? = nil,
            roles: [String]? = nil,
            inviteExpirationMinutes: Int32? = nil
        ) {
            self.organizationId = organizationId
            self.emailAddress = emailAddress
            self.inviteRedirectUrl = inviteRedirectUrl
            self.invitedByMemberId = invitedByMemberId
            self.name = name
            self.trustedMetadata = trustedMetadata
            self.untrustedMetadata = untrustedMetadata
            self.inviteTemplateId = inviteTemplateId
            self.locale = locale
            self.roles = roles
            self.inviteExpirationMinutes = inviteExpirationMinutes
        }
    }
}

extension StytchContracts1.B2b.MagicLinks.Email.Invite.Request.CreateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.MagicLinks.Email.Invite.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Stytch-Member-Session")
        public var xStytchMemberSession: String?
        @Named("X-Stytch-Member-SessionJWT")
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.MagicLinks.Email.Invite.Request.Create.Locale {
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

extension StytchContracts1.B2b.MagicLinks.Email.Invite.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}
