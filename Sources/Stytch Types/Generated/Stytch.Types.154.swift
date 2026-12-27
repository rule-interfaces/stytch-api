public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudFingerprintLookupResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var telemetryId: String
        public var fingerprints: Stytch.Fingerprints
        public var verdict: Stytch.Verdict
        public var externalMetadata: Stytch.Metadata
        public var createdAt: String
        public var expiresAt: String
        public var statusCode: Int32
        public var properties: Stytch.Properties?
        public var rawSignals: JSON?

        public init(
            requestId: String,
            telemetryId: String,
            fingerprints: Stytch.Fingerprints,
            verdict: Stytch.Verdict,
            externalMetadata: Stytch.Metadata,
            createdAt: String,
            expiresAt: String,
            statusCode: Int32,
            properties: Stytch.Properties? = nil,
            rawSignals: JSON? = nil
        ) {
            self.requestId = requestId
            self.telemetryId = telemetryId
            self.fingerprints = fingerprints
            self.verdict = verdict
            self.externalMetadata = externalMetadata
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.statusCode = statusCode
            self.properties = properties
            self.rawSignals = rawSignals
        }
    }
}
