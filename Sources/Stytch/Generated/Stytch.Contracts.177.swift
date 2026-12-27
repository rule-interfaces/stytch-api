import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Fingerprint {
    public struct Lookup: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Fingerprint {
    public var lookup: Stytch.Path.Fingerprint.Lookup { .init(contract: contract) }
}

extension Stytch.Path.Fingerprint.Lookup {
    public func create(telemetryId: String, externalMetadata: Stytch.Metadata? = nil) async throws(Stytch.Failure) -> Stytch.FraudFingerprintLookupResponse {
        try await self.contract.fingerprint.lookup.create(StytchContracts2.Fingerprint.Lookup.Request.Create(telemetryId: telemetryId, externalMetadata: externalMetadata))
    }
}
