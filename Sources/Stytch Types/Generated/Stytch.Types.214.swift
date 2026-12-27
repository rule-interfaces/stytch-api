public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMConnectionWithToken: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var connectionId: String
        public var status: String
        public var displayName: String
        public var identityProvider: String
        public var baseUrl: String
        public var bearerToken: String
        public var scimGroupImplicitRoleAssignments: [Stytch.SCIMGroupImplicitRoleAssignments]
        public var bearerTokenExpiresAt: String?

        public init(
            organizationId: String,
            connectionId: String,
            status: String,
            displayName: String,
            identityProvider: String,
            baseUrl: String,
            bearerToken: String,
            scimGroupImplicitRoleAssignments: [Stytch.SCIMGroupImplicitRoleAssignments],
            bearerTokenExpiresAt: String? = nil
        ) {
            self.organizationId = organizationId
            self.connectionId = connectionId
            self.status = status
            self.displayName = displayName
            self.identityProvider = identityProvider
            self.baseUrl = baseUrl
            self.bearerToken = bearerToken
            self.scimGroupImplicitRoleAssignments = scimGroupImplicitRoleAssignments
            self.bearerTokenExpiresAt = bearerTokenExpiresAt
        }
    }
}
