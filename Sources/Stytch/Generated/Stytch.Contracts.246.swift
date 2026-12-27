import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.User {
    public struct ExchangePrimaryFactor: Sendable {
        package let contract: StytchContracts.API
        package let userId: String
    }
}

extension Stytch.Path.User {
    public var exchangePrimaryFactor: Stytch.Path.User.ExchangePrimaryFactor { .init(contract: contract, userId: userId) }
}

extension Stytch.Path.User.ExchangePrimaryFactor {
    public func replace(emailAddress: String? = nil, phoneNumber: String? = nil) async throws(Stytch.Failure) -> Stytch.UserExchangePrimaryFactorResponse {
        try await self.contract.users.exchangePrimaryFactor.replace(
            userId: self.userId,
            StytchContracts2.Users.ExchangePrimaryFactor.Request.Replace(emailAddress: emailAddress, phoneNumber: phoneNumber)
        )
    }
}
