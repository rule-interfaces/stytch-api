public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMConnectionWithNextToken: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var connectionId: String
        public var status: String
        public var displayName: String
        public var baseUrl: String
        public var identityProvider: String
        public var bearerTokenLastFour: String
        public var nextBearerToken: String
        public var scimGroupImplicitRoleAssignments: [Stytch.SCIMGroupImplicitRoleAssignments]
        public var bearerTokenExpiresAt: String?
        public var nextBearerTokenExpiresAt: String?

        public init(
            organizationId: String,
            connectionId: String,
            status: String,
            displayName: String,
            baseUrl: String,
            identityProvider: String,
            bearerTokenLastFour: String,
            nextBearerToken: String,
            scimGroupImplicitRoleAssignments: [Stytch.SCIMGroupImplicitRoleAssignments],
            bearerTokenExpiresAt: String? = nil,
            nextBearerTokenExpiresAt: String? = nil
        ) {
            self.organizationId = organizationId
            self.connectionId = connectionId
            self.status = status
            self.displayName = displayName
            self.baseUrl = baseUrl
            self.identityProvider = identityProvider
            self.bearerTokenLastFour = bearerTokenLastFour
            self.nextBearerToken = nextBearerToken
            self.scimGroupImplicitRoleAssignments = scimGroupImplicitRoleAssignments
            self.bearerTokenExpiresAt = bearerTokenExpiresAt
            self.nextBearerTokenExpiresAt = nextBearerTokenExpiresAt
        }
    }
}
