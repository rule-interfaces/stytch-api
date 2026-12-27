public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BSCIMConnectionGetGroupsResponse: Hashable, Sendable, JSON.Coded {
        public var scimGroups: [Stytch.SCIMGroup]
        public var statusCode: Int32
        public var nextCursor: String?

        public init(scimGroups: [Stytch.SCIMGroup], statusCode: Int32, nextCursor: String? = nil) {
            self.scimGroups = scimGroups
            self.statusCode = statusCode
            self.nextCursor = nextCursor
        }
    }
}
