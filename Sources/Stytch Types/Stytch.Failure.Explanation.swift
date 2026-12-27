import Coder_Macros
public import JSON
public import JSON_Macros

extension Stytch.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var errorType: String?
        public var errorMessage: String?

        public init(errorType: String? = nil, errorMessage: String? = nil) {
            self.errorType = errorType
            self.errorMessage = errorMessage
        }
    }
}
