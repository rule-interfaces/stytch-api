public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Rules {
    public struct Set: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Rules {
    public var set: Stytch.Path.Rules.Set { .init(contract: contract) }
}

extension Stytch.Path.Rules.Set {
    public func create(
        action: StytchContracts2.Rules.Set.Request.Create.Action,
        visitorId: String? = nil,
        browserId: String? = nil,
        visitorFingerprint: String? = nil,
        browserFingerprint: String? = nil,
        hardwareFingerprint: String? = nil,
        networkFingerprint: String? = nil,
        expiresInMinutes: Int32? = nil,
        description: String? = nil,
        cidrBlock: String? = nil,
        countryCode: String? = nil,
        asn: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.FraudRulesSetResponse {
        try await self.contract.rules.set.create(
            StytchContracts2.Rules.Set.Request.Create(
                action: action,
                visitorId: visitorId,
                browserId: browserId,
                visitorFingerprint: visitorFingerprint,
                browserFingerprint: browserFingerprint,
                hardwareFingerprint: hardwareFingerprint,
                networkFingerprint: networkFingerprint,
                expiresInMinutes: expiresInMinutes,
                description: description,
                cidrBlock: cidrBlock,
                countryCode: countryCode,
                asn: asn
            )
        )
    }
}
