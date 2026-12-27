public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DebugWhoamiResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var projectId: String
        public var name: String
        public var statusCode: Int32

        public init(requestId: String, projectId: String, name: String, statusCode: Int32) {
            self.requestId = requestId
            self.projectId = projectId
            self.name = name
            self.statusCode = statusCode
        }
    }
}
