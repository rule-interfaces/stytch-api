public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExchangePrimaryFactor: ExchangePrimaryFactor.Interface, Sendable {
        public protocol Interface {
            func replace(userId: String, _ request: StytchContracts2.Users.ExchangePrimaryFactor.Request.Replace) async throws(Stytch.Failure) -> Stytch.UserExchangePrimaryFactorResponse
        }
    }
}

extension StytchContracts2.Users.ExchangePrimaryFactor: HTTP.Interface {}

extension StytchContracts2.Users.ExchangePrimaryFactor.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        "exchange_primary_factor"
        HTTP.Body.json(StytchContracts2.Users.ExchangePrimaryFactor.Request.Replace.self)
    }
}

extension StytchContracts2.Users.ExchangePrimaryFactor {
    public enum Request {}
}

extension StytchContracts2.Users.ExchangePrimaryFactor.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var phoneNumber: String?

        public init(emailAddress: String? = nil, phoneNumber: String? = nil) {
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
        }
    }
}
