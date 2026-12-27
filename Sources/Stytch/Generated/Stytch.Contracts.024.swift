public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Members {
    public struct DangerouslyGet: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Organizations.Members {
    public var dangerouslyGet: Stytch.Path.B2b.Organizations.Members.DangerouslyGet { .init(contract: contract) }
}
