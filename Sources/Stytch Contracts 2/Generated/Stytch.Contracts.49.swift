public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.M2m {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var search: StytchContracts2.M2m.Clients.Search { get }
            var secrets: StytchContracts2.M2m.Clients.Secrets { get }
            func get(clientId: String) async throws(Stytch.Failure) -> Stytch.M2MClientsGetResponse
            func update(clientId: String, _ request: StytchContracts2.M2m.Clients.Request.Update) async throws(Stytch.Failure) -> Stytch.M2MClientsUpdateResponse
            func delete(clientId: String) async throws(Stytch.Failure) -> Stytch.M2MClientsDeleteResponse
            func create(_ request: StytchContracts2.M2m.Clients.Request.Create) async throws(Stytch.Failure) -> Stytch.M2MClientsCreateResponse
        }
    }
}

extension StytchContracts2.M2m.Clients: HTTP.Interface {}

extension StytchContracts2.M2m.Clients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/m2m/clients"
        \.clientId
    }
}

extension StytchContracts2.M2m.Clients.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/m2m/clients"
        \.clientId
        HTTP.Body.json(StytchContracts2.M2m.Clients.Request.Update.self)
    }
}

extension StytchContracts2.M2m.Clients.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/m2m/clients"
        \.clientId
    }
}

extension StytchContracts2.M2m.Clients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/m2m/clients"
        HTTP.Body.json(StytchContracts2.M2m.Clients.Request.Create.self)
    }
}

extension StytchContracts2.M2m.Clients {
    public enum Request {}
}

extension StytchContracts2.M2m.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var clientName: String?
        public var clientDescription: String?
        public var status: StytchContracts2.M2m.Clients.Request.Update.Status?
        public var scopes: [String]?
        public var trustedMetadata: JSON?

        public init(
            clientName: String? = nil,
            clientDescription: String? = nil,
            status: StytchContracts2.M2m.Clients.Request.Update.Status? = nil,
            scopes: [String]? = nil,
            trustedMetadata: JSON? = nil
        ) {
            self.clientName = clientName
            self.clientDescription = clientDescription
            self.status = status
            self.scopes = scopes
            self.trustedMetadata = trustedMetadata
        }
    }
}

extension StytchContracts2.M2m.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]
        public var clientId: String?
        public var clientSecret: String?
        public var clientName: String?
        public var clientDescription: String?
        public var trustedMetadata: JSON?

        public init(scopes: [String], clientId: String? = nil, clientSecret: String? = nil, clientName: String? = nil, clientDescription: String? = nil, trustedMetadata: JSON? = nil) {
            self.scopes = scopes
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.clientName = clientName
            self.clientDescription = clientDescription
            self.trustedMetadata = trustedMetadata
        }
    }
}

extension StytchContracts2.M2m.Clients.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension StytchContracts2.M2m.Clients.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
