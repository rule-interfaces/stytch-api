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

extension StytchContracts1.B2b.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var reactivate: StytchContracts1.B2b.Organizations.Members.Reactivate { get }
            var mfaPhoneNumbers: StytchContracts1.B2b.Organizations.Members.MfaPhoneNumbers { get }
            var totp: StytchContracts1.B2b.Organizations.Members.Totp { get }
            var search: StytchContracts1.B2b.Organizations.Members.Search { get }
            var passwords: StytchContracts1.B2b.Organizations.Members.Passwords { get }
            var dangerouslyGet: StytchContracts1.B2b.Organizations.Members.DangerouslyGet { get }
            var oidcProviders: StytchContracts1.B2b.Organizations.Members.OidcProviders { get }
            var connectedApps: StytchContracts1.B2b.Organizations.Members.ConnectedApps { get }
            var externalId: StytchContracts1.B2b.Organizations.Members.ExternalId { get }
            var oauthProviders: StytchContracts1.B2b.Organizations.Members.OauthProviders { get }
            func update(
                organizationId: String,
                memberId: String,
                _ headers: StytchContracts1.B2b.Organizations.Members.Request.UpdateHeaders,
                _ request: StytchContracts1.B2b.Organizations.Members.Request.Update
            ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersUpdateResponse
            func delete(
                organizationId: String,
                memberId: String,
                _ headers: StytchContracts1.B2b.Organizations.Members.Request.DeleteHeaders
            ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersDeleteResponse
            func unlinkRetiredEmail(
                organizationId: String,
                memberId: String,
                _ headers: StytchContracts1.B2b.Organizations.Members.Request.UnlinkRetiredEmailHeaders,
                _ request: StytchContracts1.B2b.Organizations.Members.Request.UnlinkRetiredEmail
            ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersUnlinkRetiredEmailResponse
            func startEmailUpdate(
                organizationId: String,
                memberId: String,
                _ headers: StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdateHeaders,
                _ request: StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate
            ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersStartEmailUpdateResponse
            func create(
                organizationId: String,
                _ headers: StytchContracts1.B2b.Organizations.Members.Request.CreateHeaders,
                _ request: StytchContracts1.B2b.Organizations.Members.Request.Create
            ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersCreateResponse
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members: HTTP.Interface {}

extension StytchContracts1.B2b.Organizations.Members.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/b2b/organizations"
        \.organizationId
        "members"
        \.memberId
        HTTP.Header.record(StytchContracts1.B2b.Organizations.Members.Request.UpdateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Organizations.Members.Request.Update.self)
    }
}

extension StytchContracts1.B2b.Organizations.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/b2b/organizations"
        \.organizationId
        "members"
        \.memberId
        HTTP.Header.record(StytchContracts1.B2b.Organizations.Members.Request.DeleteHeaders.self)
    }
}

extension StytchContracts1.B2b.Organizations.Members.UnlinkRetiredEmail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/organizations"
        \.organizationId
        "members"
        \.memberId
        "unlink_retired_email"
        HTTP.Header.record(StytchContracts1.B2b.Organizations.Members.Request.UnlinkRetiredEmailHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Organizations.Members.Request.UnlinkRetiredEmail.self)
    }
}

extension StytchContracts1.B2b.Organizations.Members.StartEmailUpdate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/organizations"
        \.organizationId
        "members"
        \.memberId
        "start_email_update"
        HTTP.Header.record(StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate.self)
    }
}

extension StytchContracts1.B2b.Organizations.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/organizations"
        \.organizationId
        "members"
        HTTP.Header.record(StytchContracts1.B2b.Organizations.Members.Request.CreateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Organizations.Members.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Organizations.Members {
    public enum Request {}
}

extension StytchContracts1.B2b.Organizations.Members.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var trustedMetadata: JSON?
        public var untrustedMetadata: JSON?
        public var isBreakglass: Bool?
        public var mfaPhoneNumber: String?
        public var mfaEnrolled: Bool?
        public var roles: [String]?
        public var preserveExistingSessions: Bool?
        public var defaultMfaMethod: String?
        public var emailAddress: String?
        public var externalId: String?
        public var unlinkEmail: Bool?

        public init(
            name: String? = nil,
            trustedMetadata: JSON? = nil,
            untrustedMetadata: JSON? = nil,
            isBreakglass: Bool? = nil,
            mfaPhoneNumber: String? = nil,
            mfaEnrolled: Bool? = nil,
            roles: [String]? = nil,
            preserveExistingSessions: Bool? = nil,
            defaultMfaMethod: String? = nil,
            emailAddress: String? = nil,
            externalId: String? = nil,
            unlinkEmail: Bool? = nil
        ) {
            self.name = name
            self.trustedMetadata = trustedMetadata
            self.untrustedMetadata = untrustedMetadata
            self.isBreakglass = isBreakglass
            self.mfaPhoneNumber = mfaPhoneNumber
            self.mfaEnrolled = mfaEnrolled
            self.roles = roles
            self.preserveExistingSessions = preserveExistingSessions
            self.defaultMfaMethod = defaultMfaMethod
            self.emailAddress = emailAddress
            self.externalId = externalId
            self.unlinkEmail = unlinkEmail
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Request {
    public struct UnlinkRetiredEmailHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlinkRetiredEmail: Hashable, Sendable, JSON.Coded {
        public var emailId: String?
        public var emailAddress: String?

        public init(emailId: String? = nil, emailAddress: String? = nil) {
            self.emailId = emailId
            self.emailAddress = emailAddress
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Request {
    public struct StartEmailUpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartEmailUpdate: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var loginRedirectUrl: String?
        public var locale: StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate.Locale?
        public var loginTemplateId: String?
        public var deliveryMethod: StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate.DeliveryMethod?

        public init(
            emailAddress: String,
            loginRedirectUrl: String? = nil,
            locale: StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate.Locale? = nil,
            loginTemplateId: String? = nil,
            deliveryMethod: StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate.DeliveryMethod? = nil
        ) {
            self.emailAddress = emailAddress
            self.loginRedirectUrl = loginRedirectUrl
            self.locale = locale
            self.loginTemplateId = loginTemplateId
            self.deliveryMethod = deliveryMethod
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var name: String?
        public var trustedMetadata: JSON?
        public var untrustedMetadata: JSON?
        public var createMemberAsPending: Bool?
        public var isBreakglass: Bool?
        public var mfaPhoneNumber: String?
        public var mfaEnrolled: Bool?
        public var roles: [String]?
        public var externalId: String?

        public init(
            emailAddress: String,
            name: String? = nil,
            trustedMetadata: JSON? = nil,
            untrustedMetadata: JSON? = nil,
            createMemberAsPending: Bool? = nil,
            isBreakglass: Bool? = nil,
            mfaPhoneNumber: String? = nil,
            mfaEnrolled: Bool? = nil,
            roles: [String]? = nil,
            externalId: String? = nil
        ) {
            self.emailAddress = emailAddress
            self.name = name
            self.trustedMetadata = trustedMetadata
            self.untrustedMetadata = untrustedMetadata
            self.createMemberAsPending = createMemberAsPending
            self.isBreakglass = isBreakglass
            self.mfaPhoneNumber = mfaPhoneNumber
            self.mfaEnrolled = mfaEnrolled
            self.roles = roles
            self.externalId = externalId
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Request.UpdateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Organizations.Members.Request.UpdateHeaders {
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

extension StytchContracts1.B2b.Organizations.Members.Request.DeleteHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Organizations.Members.Request.DeleteHeaders {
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

extension StytchContracts1.B2b.Organizations.Members.Request.UnlinkRetiredEmailHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Organizations.Members.Request.UnlinkRetiredEmailHeaders {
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

extension StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdateHeaders {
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

extension StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate.Locale {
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

extension StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate.DeliveryMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL_MAGIC_LINK": .emailMagicLink
            case "EMAIL_OTP": .emailOtp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailMagicLink: "EMAIL_MAGIC_LINK"
        case .emailOtp: "EMAIL_OTP"
        case .other(let value): value
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case es
        case ptBr
        case fr
        case other(String)
    }
}

extension StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate {
    public enum DeliveryMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailMagicLink
        case emailOtp
        case other(String)
    }
}

extension StytchContracts1.B2b.Organizations.Members.Request.CreateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Organizations.Members.Request.CreateHeaders {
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
