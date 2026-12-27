public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMembersGetConnectedAppsResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var connectedApps: [Stytch.MemberConnectedApp]
        public var statusCode: Int32

        public init(requestId: String, connectedApps: [Stytch.MemberConnectedApp], statusCode: Int32) {
            self.requestId = requestId
            self.connectedApps = connectedApps
            self.statusCode = statusCode
        }
    }
}
