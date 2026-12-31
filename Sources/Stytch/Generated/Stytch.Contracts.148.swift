public import Stytch_Types

extension Stytch.Path.Users {
    public struct Totps: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Users {
    public var totps: Stytch.Path.Users.Totps { .init(contract: contract) }
}
