public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var projectId: String
        public var metrics: [Stytch.ProjectMetric]
        public var statusCode: Int32

        public init(requestId: String, projectId: String, metrics: [Stytch.ProjectMetric], statusCode: Int32) {
            self.requestId = requestId
            self.projectId = projectId
            self.metrics = metrics
            self.statusCode = statusCode
        }
    }
}
