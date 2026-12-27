public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Totp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Migrate: Migrate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Totp.Migrate.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BTOTPMigrateResponse
        }
    }
}

extension StytchContracts1.B2b.Totp.Migrate: HTTP.Interface {}

extension StytchContracts1.B2b.Totp.Migrate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/totp/migrate"
        HTTP.Body.json(StytchContracts1.B2b.Totp.Migrate.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Totp.Migrate {
    public enum Request {}
}

extension StytchContracts1.B2b.Totp.Migrate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var memberId: String
        public var secret: String
        public var recoveryCodes: [String]

        public init(organizationId: String, memberId: String, secret: String, recoveryCodes: [String]) {
            self.organizationId = organizationId
            self.memberId = memberId
            self.secret = secret
            self.recoveryCodes = recoveryCodes
        }
    }
}
