public import Stytch_Types

extension Stytch {
    public struct Path: Sendable {
        package let contract: StytchContracts.API

        public init(_ api: StytchContracts.API) { contract = api }
    }
}
