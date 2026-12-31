import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sessions {
    public struct JwksStep: Sendable {
        package let contract: StytchContracts.API
        package let projectId: String
    }
}

extension Stytch.Path.B2b.Sessions {
    public func jwks(_ projectId: String) -> Stytch.Path.B2b.Sessions.JwksStep { .init(contract: contract, projectId: projectId) }
}

extension Stytch.Path.B2b.Sessions.JwksStep {
    public func get() async throws(Stytch.Failure) -> Stytch.B2BSessionGetJWKSResponse { try await self.contract.b2b.sessions.jwks.get(projectId: self.projectId) }
}
