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

extension StytchContracts1.B2b.Organizations.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DangerouslyGet: DangerouslyGet.Interface, Sendable {
        public protocol Interface {
            func get(memberId: String, _ query: StytchContracts1.B2b.Organizations.Members.DangerouslyGet.Request.GetQuery) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersGetResponse
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.DangerouslyGet: HTTP.Interface {}

extension StytchContracts1.B2b.Organizations.Members.DangerouslyGet.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/organizations/members/dangerously_get"
        \.memberId
        HTTP.Query.form(StytchContracts1.B2b.Organizations.Members.DangerouslyGet.Request.GetQuery.self)
    }
}

extension StytchContracts1.B2b.Organizations.Members.DangerouslyGet {
    public enum Request {}
}

extension StytchContracts1.B2b.Organizations.Members.DangerouslyGet.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeDeleted: Bool?

        public init(includeDeleted: Bool? = nil) {
            self.includeDeleted = includeDeleted
        }
    }
}
