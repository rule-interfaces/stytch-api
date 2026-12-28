import Coder_Macros
public import JSON
public import JSON_Macros

extension Stytch.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("error_type") public var type: String?
        @Named("error_message") public var message: String?

        public init(type: String? = nil, message: String? = nil) {
            self.type = type
            self.message = message
        }
    }
}
