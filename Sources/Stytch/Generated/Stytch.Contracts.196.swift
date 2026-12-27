public import Stytch_Types

extension Stytch.Path.M2m.Client {
    public struct Secrets: Sendable {
        package let contract: StytchContracts.API
        package let clientId: String
    }
}

extension Stytch.Path.M2m.Client {
    public var secrets: Stytch.Path.M2m.Client.Secrets { .init(contract: contract, clientId: clientId) }
}
