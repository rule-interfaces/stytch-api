public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.Organizations.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OauthProviders: OauthProviders.Interface, Sendable {
        public protocol Interface {
            var google: StytchContracts1.B2b.Organizations.Members.OauthProviders.Google { get }
            var microsoft: StytchContracts1.B2b.Organizations.Members.OauthProviders.Microsoft { get }
            var slack: StytchContracts1.B2b.Organizations.Members.OauthProviders.Slack { get }
            var hubspot: StytchContracts1.B2b.Organizations.Members.OauthProviders.Hubspot { get }
            var github: StytchContracts1.B2b.Organizations.Members.OauthProviders.Github { get }
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.OauthProviders: HTTP.Interface {}
