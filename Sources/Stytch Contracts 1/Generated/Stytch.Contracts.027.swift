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

extension StytchContracts1.B2b.Organizations.Members.OauthProviders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Google: Google.Interface, Sendable {
        public protocol Interface {
            func get(
                organizationId: String,
                memberId: String,
                _ query: StytchContracts1.B2b.Organizations.Members.OauthProviders.Google.Request.GetQuery
            ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersOAuthProvidersGoogleResponse
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.OauthProviders.Google: HTTP.Interface {}

extension StytchContracts1.B2b.Organizations.Members.OauthProviders.Google.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/organizations"
        \.organizationId
        "members"
        \.memberId
        "oauth_providers/google"
        HTTP.Query.form(StytchContracts1.B2b.Organizations.Members.OauthProviders.Google.Request.GetQuery.self)
    }
}

extension StytchContracts1.B2b.Organizations.Members.OauthProviders.Google {
    public enum Request {}
}

extension StytchContracts1.B2b.Organizations.Members.OauthProviders.Google.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeRefreshToken: Bool?

        public init(includeRefreshToken: Bool? = nil) {
            self.includeRefreshToken = includeRefreshToken
        }
    }
}
