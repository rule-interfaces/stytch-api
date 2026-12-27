public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMConnection: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var connectionId: String
        public var status: String
        public var displayName: String
        public var identityProvider: String
        public var baseUrl: String
        public var bearerTokenLastFour: String
        public var scimGroupImplicitRoleAssignments: [Stytch.SCIMGroupImplicitRoleAssignments]
        public var nextBearerTokenLastFour: String
        public var bearerTokenExpiresAt: String?
        public var nextBearerTokenExpiresAt: String?

        public init(
            organizationId: String,
            connectionId: String,
            status: String,
            displayName: String,
            identityProvider: String,
            baseUrl: String,
            bearerTokenLastFour: String,
            scimGroupImplicitRoleAssignments: [Stytch.SCIMGroupImplicitRoleAssignments],
            nextBearerTokenLastFour: String,
            bearerTokenExpiresAt: String? = nil,
            nextBearerTokenExpiresAt: String? = nil
        ) {
            self.organizationId = organizationId
            self.connectionId = connectionId
            self.status = status
            self.displayName = displayName
            self.identityProvider = identityProvider
            self.baseUrl = baseUrl
            self.bearerTokenLastFour = bearerTokenLastFour
            self.scimGroupImplicitRoleAssignments = scimGroupImplicitRoleAssignments
            self.nextBearerTokenLastFour = nextBearerTokenLastFour
            self.bearerTokenExpiresAt = bearerTokenExpiresAt
            self.nextBearerTokenExpiresAt = nextBearerTokenExpiresAt
        }
    }
}
