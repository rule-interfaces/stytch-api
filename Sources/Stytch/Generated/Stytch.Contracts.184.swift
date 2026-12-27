public import Stytch_Types

extension Stytch.Path {
    public struct Email: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var email: Stytch.Path.Email { .init(contract: contract) }
}
