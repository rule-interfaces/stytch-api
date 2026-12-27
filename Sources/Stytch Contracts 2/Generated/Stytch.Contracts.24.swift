public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.CryptoWallets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            var start: StytchContracts2.CryptoWallets.Authenticate.Start { get }
            func create(_ request: StytchContracts2.CryptoWallets.Authenticate.Request.Create) async throws(Stytch.Failure) -> Stytch.CryptoWalletAuthenticateResponse
        }
    }
}

extension StytchContracts2.CryptoWallets.Authenticate: HTTP.Interface {}

extension StytchContracts2.CryptoWallets.Authenticate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/crypto_wallets/authenticate"
        HTTP.Body.json(StytchContracts2.CryptoWallets.Authenticate.Request.Create.self)
    }
}

extension StytchContracts2.CryptoWallets.Authenticate {
    public enum Request {}
}

extension StytchContracts2.CryptoWallets.Authenticate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cryptoWalletType: String
        public var cryptoWalletAddress: String
        public var signature: String
        public var sessionToken: String?
        public var sessionDurationMinutes: Int32?
        public var sessionJwt: String?
        public var sessionCustomClaims: JSON?
        public var telemetryId: String?

        public init(
            cryptoWalletType: String,
            cryptoWalletAddress: String,
            signature: String,
            sessionToken: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionJwt: String? = nil,
            sessionCustomClaims: JSON? = nil,
            telemetryId: String? = nil
        ) {
            self.cryptoWalletType = cryptoWalletType
            self.cryptoWalletAddress = cryptoWalletAddress
            self.signature = signature
            self.sessionToken = sessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionJwt = sessionJwt
            self.sessionCustomClaims = sessionCustomClaims
            self.telemetryId = telemetryId
        }
    }
}
