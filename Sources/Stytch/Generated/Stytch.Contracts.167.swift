import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Sessions {
    public struct JwksStep: Sendable {
        package let contract: StytchContracts.API
        package let projectId: String
    }
}

extension Stytch.Path.Sessions {
    public func jwks(_ projectId: String) -> Stytch.Path.Sessions.JwksStep { .init(contract: contract, projectId: projectId) }
}

extension Stytch.Path.Sessions.JwksStep {
    public func get() async throws(Stytch.Failure) -> Stytch.SessionGetJWKSResponse { try await self.contract.sessions.jwks.get(projectId: self.projectId) }
}
