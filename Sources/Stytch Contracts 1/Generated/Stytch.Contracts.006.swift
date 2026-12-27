public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.ConnectedApps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var search: StytchContracts1.ConnectedApps.Clients.Search { get }
            var secrets: StytchContracts1.ConnectedApps.Clients.Secrets { get }
            func get(clientId: String) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsGetResponse
            func update(clientId: String, _ request: StytchContracts1.ConnectedApps.Clients.Request.Update) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsUpdateResponse
            func delete(clientId: String) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsDeleteResponse
            func create(_ request: StytchContracts1.ConnectedApps.Clients.Request.Create) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsCreateResponse
        }
    }
}

extension StytchContracts1.ConnectedApps.Clients: HTTP.Interface {}

extension StytchContracts1.ConnectedApps.Clients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/connected_apps/clients"
        \.clientId
    }
}

extension StytchContracts1.ConnectedApps.Clients.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/connected_apps/clients"
        \.clientId
        HTTP.Body.json(StytchContracts1.ConnectedApps.Clients.Request.Update.self)
    }
}

extension StytchContracts1.ConnectedApps.Clients.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/connected_apps/clients"
        \.clientId
    }
}

extension StytchContracts1.ConnectedApps.Clients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/connected_apps/clients"
        HTTP.Body.json(StytchContracts1.ConnectedApps.Clients.Request.Create.self)
    }
}

extension StytchContracts1.ConnectedApps.Clients {
    public enum Request {}
}

extension StytchContracts1.ConnectedApps.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var clientName: String?
        public var clientDescription: String?
        public var redirectUrls: [String]?
        public var fullAccessAllowed: Bool?
        public var accessTokenExpiryMinutes: Int32?
        public var accessTokenCustomAudience: String?
        public var accessTokenTemplateContent: String?
        public var postLogoutRedirectUrls: [String]?
        public var logoUrl: String?
        public var bypassConsentForOfflineAccess: Bool?
        public var idTokenTemplateContent: String?

        public init(
            clientName: String? = nil,
            clientDescription: String? = nil,
            redirectUrls: [String]? = nil,
            fullAccessAllowed: Bool? = nil,
            accessTokenExpiryMinutes: Int32? = nil,
            accessTokenCustomAudience: String? = nil,
            accessTokenTemplateContent: String? = nil,
            postLogoutRedirectUrls: [String]? = nil,
            logoUrl: String? = nil,
            bypassConsentForOfflineAccess: Bool? = nil,
            idTokenTemplateContent: String? = nil
        ) {
            self.clientName = clientName
            self.clientDescription = clientDescription
            self.redirectUrls = redirectUrls
            self.fullAccessAllowed = fullAccessAllowed
            self.accessTokenExpiryMinutes = accessTokenExpiryMinutes
            self.accessTokenCustomAudience = accessTokenCustomAudience
            self.accessTokenTemplateContent = accessTokenTemplateContent
            self.postLogoutRedirectUrls = postLogoutRedirectUrls
            self.logoUrl = logoUrl
            self.bypassConsentForOfflineAccess = bypassConsentForOfflineAccess
            self.idTokenTemplateContent = idTokenTemplateContent
        }
    }
}

extension StytchContracts1.ConnectedApps.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientType: StytchContracts1.ConnectedApps.Clients.Request.Create.ClientType
        public var clientName: String?
        public var clientDescription: String?
        public var redirectUrls: [String]?
        public var fullAccessAllowed: Bool?
        public var accessTokenExpiryMinutes: Int32?
        public var accessTokenCustomAudience: String?
        public var accessTokenTemplateContent: String?
        public var postLogoutRedirectUrls: [String]?
        public var logoUrl: String?
        public var bypassConsentForOfflineAccess: Bool?
        public var idTokenTemplateContent: String?

        public init(
            clientType: StytchContracts1.ConnectedApps.Clients.Request.Create.ClientType,
            clientName: String? = nil,
            clientDescription: String? = nil,
            redirectUrls: [String]? = nil,
            fullAccessAllowed: Bool? = nil,
            accessTokenExpiryMinutes: Int32? = nil,
            accessTokenCustomAudience: String? = nil,
            accessTokenTemplateContent: String? = nil,
            postLogoutRedirectUrls: [String]? = nil,
            logoUrl: String? = nil,
            bypassConsentForOfflineAccess: Bool? = nil,
            idTokenTemplateContent: String? = nil
        ) {
            self.clientType = clientType
            self.clientName = clientName
            self.clientDescription = clientDescription
            self.redirectUrls = redirectUrls
            self.fullAccessAllowed = fullAccessAllowed
            self.accessTokenExpiryMinutes = accessTokenExpiryMinutes
            self.accessTokenCustomAudience = accessTokenCustomAudience
            self.accessTokenTemplateContent = accessTokenTemplateContent
            self.postLogoutRedirectUrls = postLogoutRedirectUrls
            self.logoUrl = logoUrl
            self.bypassConsentForOfflineAccess = bypassConsentForOfflineAccess
            self.idTokenTemplateContent = idTokenTemplateContent
        }
    }
}

extension StytchContracts1.ConnectedApps.Clients.Request.Create.ClientType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first_party": .firstParty
            case "first_party_public": .firstPartyPublic
            case "third_party": .thirdParty
            case "third_party_public": .thirdPartyPublic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstParty: "first_party"
        case .firstPartyPublic: "first_party_public"
        case .thirdParty: "third_party"
        case .thirdPartyPublic: "third_party_public"
        case .other(let value): value
        }
    }
}

extension StytchContracts1.ConnectedApps.Clients.Request.Create {
    public enum ClientType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstParty
        case firstPartyPublic
        case thirdParty
        case thirdPartyPublic
        case other(String)
    }
}
