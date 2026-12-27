public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var firstName: String?
        public var middleName: String?
        public var lastName: String?

        public init(firstName: String? = nil, middleName: String? = nil, lastName: String? = nil) {
            self.firstName = firstName
            self.middleName = middleName
            self.lastName = lastName
        }
    }
}
