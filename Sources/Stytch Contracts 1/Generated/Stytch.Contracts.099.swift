public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Passwords.Discovery.Email.Reset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Start.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BPasswordsDiscoveryEmailResetStartResponse
        }
    }
}

extension StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Start: HTTP.Interface {}

extension StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Start.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/passwords/discovery/email/reset/start"
        HTTP.Body.json(StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Start.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Start {
    public enum Request {}
}

extension StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Start.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var resetPasswordRedirectUrl: String?
        public var discoveryRedirectUrl: String?
        public var resetPasswordTemplateId: String?
        public var resetPasswordExpirationMinutes: Int32?
        public var pkceCodeChallenge: String?
        public var locale: String?
        public var verifyEmailTemplateId: String?

        public init(
            emailAddress: String,
            resetPasswordRedirectUrl: String? = nil,
            discoveryRedirectUrl: String? = nil,
            resetPasswordTemplateId: String? = nil,
            resetPasswordExpirationMinutes: Int32? = nil,
            pkceCodeChallenge: String? = nil,
            locale: String? = nil,
            verifyEmailTemplateId: String? = nil
        ) {
            self.emailAddress = emailAddress
            self.resetPasswordRedirectUrl = resetPasswordRedirectUrl
            self.discoveryRedirectUrl = discoveryRedirectUrl
            self.resetPasswordTemplateId = resetPasswordTemplateId
            self.resetPasswordExpirationMinutes = resetPasswordExpirationMinutes
            self.pkceCodeChallenge = pkceCodeChallenge
            self.locale = locale
            self.verifyEmailTemplateId = verifyEmailTemplateId
        }
    }
}
