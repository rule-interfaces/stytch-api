public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.CryptoWallets.Authenticate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.CryptoWallets.Authenticate.Start.Request.Create) async throws(Stytch.Failure) -> Stytch.CryptoWalletAuthenticateStartResponse
        }
    }
}

extension StytchContracts2.CryptoWallets.Authenticate.Start: HTTP.Interface {}

extension StytchContracts2.CryptoWallets.Authenticate.Start.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/crypto_wallets/authenticate/start"
        HTTP.Body.json(StytchContracts2.CryptoWallets.Authenticate.Start.Request.Create.self)
    }
}

extension StytchContracts2.CryptoWallets.Authenticate.Start {
    public enum Request {}
}

extension StytchContracts2.CryptoWallets.Authenticate.Start.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cryptoWalletType: String
        public var cryptoWalletAddress: String
        public var userId: String?
        public var sessionToken: String?
        public var sessionJwt: String?
        public var siweParams: Stytch.SIWEParams?

        public init(cryptoWalletType: String, cryptoWalletAddress: String, userId: String? = nil, sessionToken: String? = nil, sessionJwt: String? = nil, siweParams: Stytch.SIWEParams? = nil) {
            self.cryptoWalletType = cryptoWalletType
            self.cryptoWalletAddress = cryptoWalletAddress
            self.userId = userId
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.siweParams = siweParams
        }
    }
}
