public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var search: StytchContracts2.Users.Search { get }
            var exchangePrimaryFactor: StytchContracts2.Users.ExchangePrimaryFactor { get }
            var emails: StytchContracts2.Users.Emails { get }
            var phoneNumbers: StytchContracts2.Users.PhoneNumbers { get }
            var webauthnRegistrations: StytchContracts2.Users.WebauthnRegistrations { get }
            var biometricRegistrations: StytchContracts2.Users.BiometricRegistrations { get }
            var totps: StytchContracts2.Users.Totps { get }
            var cryptoWallets: StytchContracts2.Users.CryptoWallets { get }
            var passwords: StytchContracts2.Users.Passwords { get }
            var oauth: StytchContracts2.Users.Oauth { get }
            var externalId: StytchContracts2.Users.ExternalId { get }
            var connectedApps: StytchContracts2.Users.ConnectedApps { get }
            func create(_ request: StytchContracts2.Users.Request.Create) async throws(Stytch.Failure) -> Stytch.UserCreateResponse
            func get(userId: String) async throws(Stytch.Failure) -> Stytch.UserGetResponse
            func update(userId: String, _ request: StytchContracts2.Users.Request.Update) async throws(Stytch.Failure) -> Stytch.UserUpdateResponse
            func delete(userId: String) async throws(Stytch.Failure) -> Stytch.UserDeleteResponse
        }
    }
}

extension StytchContracts2.Users: HTTP.Interface {}

extension StytchContracts2.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        HTTP.Body.json(StytchContracts2.Users.Request.Create.self)
    }
}

extension StytchContracts2.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
    }
}

extension StytchContracts2.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        HTTP.Body.json(StytchContracts2.Users.Request.Update.self)
    }
}

extension StytchContracts2.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users"
        \.userId
    }
}

extension StytchContracts2.Users {
    public enum Request {}
}

extension StytchContracts2.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var name: Stytch.Name?
        public var attributes: Stytch.Attributes?
        public var phoneNumber: String?
        public var createUserAsPending: Bool?
        public var trustedMetadata: JSON?
        public var untrustedMetadata: JSON?
        public var externalId: String?
        public var roles: [String]?

        public init(
            email: String? = nil,
            name: Stytch.Name? = nil,
            attributes: Stytch.Attributes? = nil,
            phoneNumber: String? = nil,
            createUserAsPending: Bool? = nil,
            trustedMetadata: JSON? = nil,
            untrustedMetadata: JSON? = nil,
            externalId: String? = nil,
            roles: [String]? = nil
        ) {
            self.email = email
            self.name = name
            self.attributes = attributes
            self.phoneNumber = phoneNumber
            self.createUserAsPending = createUserAsPending
            self.trustedMetadata = trustedMetadata
            self.untrustedMetadata = untrustedMetadata
            self.externalId = externalId
            self.roles = roles
        }
    }
}

extension StytchContracts2.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Stytch.Name?
        public var attributes: Stytch.Attributes?
        public var trustedMetadata: JSON?
        public var untrustedMetadata: JSON?
        public var externalId: String?
        public var roles: [String]?

        public init(name: Stytch.Name? = nil, attributes: Stytch.Attributes? = nil, trustedMetadata: JSON? = nil, untrustedMetadata: JSON? = nil, externalId: String? = nil, roles: [String]? = nil) {
            self.name = name
            self.attributes = attributes
            self.trustedMetadata = trustedMetadata
            self.untrustedMetadata = untrustedMetadata
            self.externalId = externalId
            self.roles = roles
        }
    }
}
