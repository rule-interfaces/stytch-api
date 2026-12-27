public import Stytch_Types

extension Stytch.Path {
    public struct Rules: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var rules: Stytch.Path.Rules { .init(contract: contract) }
}
