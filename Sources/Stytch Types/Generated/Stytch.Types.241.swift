public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var connectionId: String
        public var externalOrganizationId: String
        public var externalConnectionId: String
        public var displayName: String
        public var status: String
        public var externalConnectionImplicitRoleAssignments: [Stytch.ConnectionImplicitRoleAssignment]
        public var externalGroupImplicitRoleAssignments: [Stytch.GroupImplicitRoleAssignment]

        public init(
            organizationId: String,
            connectionId: String,
            externalOrganizationId: String,
            externalConnectionId: String,
            displayName: String,
            status: String,
            externalConnectionImplicitRoleAssignments: [Stytch.ConnectionImplicitRoleAssignment],
            externalGroupImplicitRoleAssignments: [Stytch.GroupImplicitRoleAssignment]
        ) {
            self.organizationId = organizationId
            self.connectionId = connectionId
            self.externalOrganizationId = externalOrganizationId
            self.externalConnectionId = externalConnectionId
            self.displayName = displayName
            self.status = status
            self.externalConnectionImplicitRoleAssignments = externalConnectionImplicitRoleAssignments
            self.externalGroupImplicitRoleAssignments = externalGroupImplicitRoleAssignments
        }
    }
}
