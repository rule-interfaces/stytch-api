public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationGetConnectedAppResponse: Hashable, Sendable, JSON.Coded {
        public var connectedAppId: String
        public var name: String
        public var description: String
        public var clientType: String
        public var activeMembers: [Stytch.OrganizationConnectedAppActiveMember]
        public var statusCode: Int32
        public var logoUrl: String?

        public init(
            connectedAppId: String,
            name: String,
            description: String,
            clientType: String,
            activeMembers: [Stytch.OrganizationConnectedAppActiveMember],
            statusCode: Int32,
            logoUrl: String? = nil
        ) {
            self.connectedAppId = connectedAppId
            self.name = name
            self.description = description
            self.clientType = clientType
            self.activeMembers = activeMembers
            self.statusCode = statusCode
            self.logoUrl = logoUrl
        }
    }
}
