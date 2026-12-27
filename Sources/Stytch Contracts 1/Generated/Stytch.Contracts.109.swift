import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts1.B2b.Sso.Saml.Connections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VerificationCertificates: VerificationCertificates.Interface, Sendable {
        public protocol Interface {
            func delete(
                organizationId: String,
                connectionId: String,
                certificateId: String,
                _ headers: StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates.Request.DeleteHeaders
            ) async throws(Stytch.Failure) -> Stytch.SSOSAMLDeleteVerificationCertificateResponse
        }
    }
}

extension StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates: HTTP.Interface {}

extension StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/b2b/sso/saml"
        \.organizationId
        "connections"
        \.connectionId
        "verification_certificates"
        \.certificateId
        HTTP.Header.record(StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates.Request.DeleteHeaders.self)
    }
}

extension StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates {
    public enum Request {}
}

extension StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates.Request.DeleteHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Stytch-Member-Session")
        public var xStytchMemberSession: String?
        @Named("X-Stytch-Member-SessionJWT")
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}
