import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sessions {
    public struct Revoke: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Sessions {
    public var revoke: Stytch.Path.B2b.Sessions.Revoke { .init(contract: contract) }
}

extension Stytch.Path.B2b.Sessions.Revoke {
    public func create(
        memberSessionId: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        memberId: String? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BSessionRevokeResponse {
        try await self.contract.b2b.sessions.revoke.create(
            StytchContracts1.B2b.Sessions.Revoke.Request.CreateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Sessions.Revoke.Request.Create(memberSessionId: memberSessionId, sessionToken: sessionToken, sessionJwt: sessionJwt, memberId: memberId)
        )
    }
}
