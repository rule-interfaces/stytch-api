public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts1.B2b.Organizations.Members.OauthProviders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slack: Slack.Interface, Sendable {
        public protocol Interface {
            func get(organizationId: String, memberId: String) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersOAuthProvidersSlackResponse
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.OauthProviders.Slack: HTTP.Interface {}

extension StytchContracts1.B2b.Organizations.Members.OauthProviders.Slack.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/organizations"
        \.organizationId
        "members"
        \.memberId
        "oauth_providers/slack"
    }
}
