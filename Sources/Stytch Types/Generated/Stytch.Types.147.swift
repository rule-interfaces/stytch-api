public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionGetResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var sessions: [Stytch.Session]
        public var statusCode: Int32

        public init(requestId: String, sessions: [Stytch.Session], statusCode: Int32) {
            self.requestId = requestId
            self.sessions = sessions
            self.statusCode = statusCode
        }
    }
}
