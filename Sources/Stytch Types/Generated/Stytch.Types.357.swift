public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMEnterpriseExtension: Hashable, Sendable, JSON.Coded {
        public var employeeNumber: String
        public var costCenter: String
        public var division: String
        public var department: String
        public var organization: String
        public var manager: Stytch.SCIMManager?

        public init(employeeNumber: String, costCenter: String, division: String, department: String, organization: String, manager: Stytch.SCIMManager? = nil) {
            self.employeeNumber = employeeNumber
            self.costCenter = costCenter
            self.division = division
            self.department = department
            self.organization = organization
            self.manager = manager
        }
    }
}
