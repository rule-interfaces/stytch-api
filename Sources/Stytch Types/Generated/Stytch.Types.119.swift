public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSOGetConnectionsResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var samlConnections: [Stytch.SAMLConnection]
        public var oidcConnections: [Stytch.OIDCConnection]
        public var externalConnections: [Stytch.Connection]
        public var statusCode: Int32

        public init(requestId: String, samlConnections: [Stytch.SAMLConnection], oidcConnections: [Stytch.OIDCConnection], externalConnections: [Stytch.Connection], statusCode: Int32) {
            self.requestId = requestId
            self.samlConnections = samlConnections
            self.oidcConnections = oidcConnections
            self.externalConnections = externalConnections
            self.statusCode = statusCode
        }
    }
}
