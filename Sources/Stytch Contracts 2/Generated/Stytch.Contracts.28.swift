public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Fingerprint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lookup: Lookup.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Fingerprint.Lookup.Request.Create) async throws(Stytch.Failure) -> Stytch.FraudFingerprintLookupResponse
        }
    }
}

extension StytchContracts2.Fingerprint.Lookup: HTTP.Interface {}

extension StytchContracts2.Fingerprint.Lookup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/fingerprint/lookup"
        HTTP.Body.json(StytchContracts2.Fingerprint.Lookup.Request.Create.self)
        HTTP.Target.Origin("https://telemetry.stytch.com")
    }
}

extension StytchContracts2.Fingerprint.Lookup {
    public enum Request {}
}

extension StytchContracts2.Fingerprint.Lookup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var telemetryId: String
        public var externalMetadata: Stytch.Metadata?

        public init(telemetryId: String, externalMetadata: Stytch.Metadata? = nil) {
            self.telemetryId = telemetryId
            self.externalMetadata = externalMetadata
        }
    }
}
