import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Debug {
    public struct Whoami: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Debug {
    public var whoami: Stytch.Path.Debug.Whoami { .init(contract: contract) }
}

extension Stytch.Path.Debug.Whoami {
    public func get() async throws(Stytch.Failure) -> Stytch.DebugWhoamiResponse { try await self.contract.debug.whoami.get() }
}
