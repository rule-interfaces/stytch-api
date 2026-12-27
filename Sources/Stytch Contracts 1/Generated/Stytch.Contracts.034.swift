public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts1.B2b.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Member: Member.Interface, Sendable {
        public protocol Interface {
            func get(organizationId: String, _ query: StytchContracts1.B2b.Organizations.Member.Request.GetQuery) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersGetResponse
        }
    }
}

extension StytchContracts1.B2b.Organizations.Member: HTTP.Interface {}

extension StytchContracts1.B2b.Organizations.Member.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/organizations"
        \.organizationId
        "member"
        HTTP.Query.form(StytchContracts1.B2b.Organizations.Member.Request.GetQuery.self)
    }
}

extension StytchContracts1.B2b.Organizations.Member {
    public enum Request {}
}

extension StytchContracts1.B2b.Organizations.Member.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var memberId: String?
        public var emailAddress: String?

        public init(memberId: String? = nil, emailAddress: String? = nil) {
            self.memberId = memberId
            self.emailAddress = emailAddress
        }
    }
}
