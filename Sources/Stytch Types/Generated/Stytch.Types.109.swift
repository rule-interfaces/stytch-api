public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSOSAMLDeleteVerificationCertificateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var certificateId: String
        public var statusCode: Int32

        public init(requestId: String, certificateId: String, statusCode: Int32) {
            self.requestId = requestId
            self.certificateId = certificateId
            self.statusCode = statusCode
        }
    }
}
