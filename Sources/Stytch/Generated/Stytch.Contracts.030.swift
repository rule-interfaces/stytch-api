public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.Members {
    public struct MfaPhoneNumbers: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.Members {
    public var mfaPhoneNumbers: Stytch.Path.B2b.Organizations.Item.Members.MfaPhoneNumbers { .init(contract: contract, organizationId: organizationId) }
}
