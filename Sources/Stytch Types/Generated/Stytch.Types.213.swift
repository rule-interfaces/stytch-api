public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMGroup: Hashable, Sendable, JSON.Coded {
        public var groupId: String
        public var groupName: String
        public var organizationId: String
        public var connectionId: String

        public init(groupId: String, groupName: String, organizationId: String, connectionId: String) {
            self.groupId = groupId
            self.groupName = groupName
            self.organizationId = organizationId
            self.connectionId = connectionId
        }
    }
}
