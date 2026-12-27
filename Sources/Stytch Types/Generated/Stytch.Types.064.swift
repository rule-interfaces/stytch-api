public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BRBACOrganizationsSetOrgPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var orgPolicy: Stytch.OrgPolicy
        public var statusCode: Int32

        public init(requestId: String, orgPolicy: Stytch.OrgPolicy, statusCode: Int32) {
            self.requestId = requestId
            self.orgPolicy = orgPolicy
            self.statusCode = statusCode
        }
    }
}
