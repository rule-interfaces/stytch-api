#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stytch_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("StytchContracts1.ConnectedApps.Clients.Search.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.ConnectedApps.Clients.Search.Create.route) }
            Self.record("StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Start.Create.route", expected: 3) {
                Benchmark.consume(StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Start.Create.route)
            }
            Self.record("StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Cancel.Create.route", expected: 3) {
                Benchmark.consume(StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Cancel.Create.route)
            }
            Self.record("StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Create.route", expected: 3) { Benchmark.consume(StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Create.route) }
            Self.record("StytchContracts1.ConnectedApps.Clients.Get.route", expected: 2) { Benchmark.consume(StytchContracts1.ConnectedApps.Clients.Get.route) }
            Self.record("StytchContracts1.ConnectedApps.Clients.Update.route", expected: 2) { Benchmark.consume(StytchContracts1.ConnectedApps.Clients.Update.route) }
            Self.record("StytchContracts1.ConnectedApps.Clients.Delete.route", expected: 2) { Benchmark.consume(StytchContracts1.ConnectedApps.Clients.Delete.route) }
            Self.record("StytchContracts1.ConnectedApps.Clients.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.ConnectedApps.Clients.Create.route) }
            Self.record("StytchContracts1.B2b.Scim.Connection.Rotate.Start.Create.route", expected: 4) { Benchmark.consume(StytchContracts1.B2b.Scim.Connection.Rotate.Start.Create.route) }
            Self.record("StytchContracts1.B2b.Scim.Connection.Rotate.Complete.Create.route", expected: 4) { Benchmark.consume(StytchContracts1.B2b.Scim.Connection.Rotate.Complete.Create.route) }
            Self.record("StytchContracts1.B2b.Scim.Connection.Rotate.Cancel.Create.route", expected: 4) { Benchmark.consume(StytchContracts1.B2b.Scim.Connection.Rotate.Cancel.Create.route) }
            Self.record("StytchContracts1.B2b.Scim.Connection.Groups.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Scim.Connection.Groups.route) }
            Self.record("StytchContracts1.B2b.Scim.Connection.Update.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Scim.Connection.Update.route) }
            Self.record("StytchContracts1.B2b.Scim.Connection.Delete.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Scim.Connection.Delete.route) }
            Self.record("StytchContracts1.B2b.Scim.Connection.Get.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Scim.Connection.Get.route) }
            Self.record("StytchContracts1.B2b.Scim.Connection.Create.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Scim.Connection.Create.route) }
            Self.record("StytchContracts1.B2b.Organizations.Search.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Organizations.Search.Create.route) }
            Self.record("StytchContracts1.B2b.Organizations.Metrics.Get.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Organizations.Metrics.Get.route) }
            Self.record("StytchContracts1.B2b.Organizations.ConnectedApps.GetOrganizationIdHeaders.route", expected: 3) {
                Benchmark.consume(StytchContracts1.B2b.Organizations.ConnectedApps.GetOrganizationIdHeaders.route)
            }
            Self.record("StytchContracts1.B2b.Organizations.ConnectedApps.GetOrganizationIdConnectedAppId.route", expected: 3) {
                Benchmark.consume(StytchContracts1.B2b.Organizations.ConnectedApps.GetOrganizationIdConnectedAppId.route)
            }
            Self.record("StytchContracts1.B2b.Organizations.ExternalId.Delete.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Organizations.ExternalId.Delete.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.Reactivate.Replace.route", expected: 4) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.Reactivate.Replace.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.MfaPhoneNumbers.Delete.route", expected: 4) {
                Benchmark.consume(StytchContracts1.B2b.Organizations.Members.MfaPhoneNumbers.Delete.route)
            }
            Self.record("StytchContracts1.B2b.Organizations.Members.Totp.Delete.route", expected: 5) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.Totp.Delete.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.Search.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.Search.Create.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.Passwords.Delete.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.Passwords.Delete.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.DangerouslyGet.Get.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.DangerouslyGet.Get.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.OidcProviders.Get.route", expected: 4) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.OidcProviders.Get.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.ConnectedApps.Get.route", expected: 4) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.ConnectedApps.Get.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.ConnectedApps.Revoke.route", expected: 5) {
                Benchmark.consume(StytchContracts1.B2b.Organizations.Members.ConnectedApps.Revoke.route)
            }
            Self.record("StytchContracts1.B2b.Organizations.Members.ExternalId.Delete.route", expected: 5) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.ExternalId.Delete.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.OauthProviders.Google.Get.route", expected: 4) {
                Benchmark.consume(StytchContracts1.B2b.Organizations.Members.OauthProviders.Google.Get.route)
            }
            Self.record("StytchContracts1.B2b.Organizations.Members.OauthProviders.Microsoft.Get.route", expected: 4) {
                Benchmark.consume(StytchContracts1.B2b.Organizations.Members.OauthProviders.Microsoft.Get.route)
            }
            Self.record("StytchContracts1.B2b.Organizations.Members.OauthProviders.Slack.Get.route", expected: 4) {
                Benchmark.consume(StytchContracts1.B2b.Organizations.Members.OauthProviders.Slack.Get.route)
            }
            Self.record("StytchContracts1.B2b.Organizations.Members.OauthProviders.Hubspot.Get.route", expected: 4) {
                Benchmark.consume(StytchContracts1.B2b.Organizations.Members.OauthProviders.Hubspot.Get.route)
            }
            Self.record("StytchContracts1.B2b.Organizations.Members.OauthProviders.Github.Get.route", expected: 4) {
                Benchmark.consume(StytchContracts1.B2b.Organizations.Members.OauthProviders.Github.Get.route)
            }
            Self.record("StytchContracts1.B2b.Organizations.Members.Update.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.Update.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.Delete.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.Delete.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.UnlinkRetiredEmail.route", expected: 4) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.UnlinkRetiredEmail.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.StartEmailUpdate.route", expected: 4) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.StartEmailUpdate.route) }
            Self.record("StytchContracts1.B2b.Organizations.Members.Create.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Organizations.Members.Create.route) }
            Self.record("StytchContracts1.B2b.Organizations.Member.Get.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Organizations.Member.Get.route) }
            Self.record("StytchContracts1.B2b.Organizations.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Organizations.Create.route) }
            Self.record("StytchContracts1.B2b.Organizations.Get.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Organizations.Get.route) }
            Self.record("StytchContracts1.B2b.Organizations.Update.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Organizations.Update.route) }
            Self.record("StytchContracts1.B2b.Organizations.Delete.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Organizations.Delete.route) }
            Self.record("StytchContracts1.B2b.Idp.Oauth.Authorize.Start.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Idp.Oauth.Authorize.Start.Create.route) }
            Self.record("StytchContracts1.B2b.Idp.Oauth.Authorize.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Idp.Oauth.Authorize.Create.route) }
            Self.record("StytchContracts1.B2b.Sessions.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Sessions.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.Sessions.Revoke.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Sessions.Revoke.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("StytchContracts1.B2b.Sessions.Exchange.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Sessions.Exchange.Create.route) }
            Self.record("StytchContracts1.B2b.Sessions.ExchangeAccessToken.Create.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Sessions.ExchangeAccessToken.Create.route) }
            Self.record("StytchContracts1.B2b.Sessions.Attest.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Sessions.Attest.Create.route) }
            Self.record("StytchContracts1.B2b.Sessions.Migrate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Sessions.Migrate.Create.route) }
            Self.record("StytchContracts1.B2b.Sessions.Jwks.Get.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Sessions.Jwks.Get.route) }
            Self.record("StytchContracts1.B2b.Sessions.Get.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Sessions.Get.route) }
            Self.record("StytchContracts1.B2b.Impersonation.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Impersonation.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.Rbac.Policy.Get.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Rbac.Policy.Get.route) }
            Self.record("StytchContracts1.B2b.Rbac.Organizations.Get.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Rbac.Organizations.Get.route) }
            Self.record("StytchContracts1.B2b.Rbac.Organizations.Replace.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Rbac.Organizations.Replace.route) }
            Self.record("StytchContracts1.B2b.RecoveryCodes.Recover.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.RecoveryCodes.Recover.Create.route) }
            Self.record("StytchContracts1.B2b.RecoveryCodes.Rotate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.RecoveryCodes.Rotate.Create.route) }
            Self.record("StytchContracts1.B2b.RecoveryCodes.Get.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.RecoveryCodes.Get.route) }
            Self.record("StytchContracts1.B2b.Totp.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Totp.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.Totp.Migrate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Totp.Migrate.Create.route) }
            Self.record("StytchContracts1.B2b.Totp.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Totp.Create.route) }
            Self.record("StytchContracts1.B2b.Discovery.IntermediateSessions.Exchange.Create.route", expected: 3) {
                Benchmark.consume(StytchContracts1.B2b.Discovery.IntermediateSessions.Exchange.Create.route)
            }
            Self.record("StytchContracts1.B2b.Discovery.Organizations.Create.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Discovery.Organizations.Create.Create.route) }
            Self.record("StytchContracts1.B2b.Discovery.Organizations.List.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Discovery.Organizations.List.route) }
            Self.record("StytchContracts1.B2b.MagicLinks.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.MagicLinks.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.MagicLinks.Email.LoginOrSignup.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.MagicLinks.Email.LoginOrSignup.Create.route) }
            Self.record("StytchContracts1.B2b.MagicLinks.Email.Invite.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.MagicLinks.Email.Invite.Create.route) }
            Self.record("StytchContracts1.B2b.MagicLinks.Email.Discovery.Send.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.MagicLinks.Email.Discovery.Send.Create.route) }
            Self.record("StytchContracts1.B2b.MagicLinks.Discovery.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.MagicLinks.Discovery.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.Oauth.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Oauth.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.Oauth.Discovery.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Oauth.Discovery.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.Otps.Sms.Send.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Otps.Sms.Send.Create.route) }
            Self.record("StytchContracts1.B2b.Otps.Sms.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Otps.Sms.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.Otps.Email.LoginOrSignup.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Otps.Email.LoginOrSignup.Create.route) }
            Self.record("StytchContracts1.B2b.Otps.Email.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Otps.Email.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.Otps.Email.Discovery.Send.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Otps.Email.Discovery.Send.Create.route) }
            Self.record("StytchContracts1.B2b.Otps.Email.Discovery.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Otps.Email.Discovery.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.Passwords.StrengthCheck.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Passwords.StrengthCheck.Create.route) }
            Self.record("StytchContracts1.B2b.Passwords.Migrate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Passwords.Migrate.Create.route) }
            Self.record("StytchContracts1.B2b.Passwords.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Passwords.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.Passwords.Email.Reset.Start.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Passwords.Email.Reset.Start.Create.route) }
            Self.record("StytchContracts1.B2b.Passwords.Email.Reset.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Passwords.Email.Reset.Create.route) }
            Self.record("StytchContracts1.B2b.Passwords.Email.RequireReset.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Passwords.Email.RequireReset.Create.route) }
            Self.record("StytchContracts1.B2b.Passwords.Session.Reset.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Passwords.Session.Reset.Create.route) }
            Self.record("StytchContracts1.B2b.Passwords.ExistingPassword.Reset.Create.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Passwords.ExistingPassword.Reset.Create.route) }
            Self.record("StytchContracts1.B2b.Passwords.Discovery.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Passwords.Discovery.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Start.Create.route", expected: 2) {
                Benchmark.consume(StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Start.Create.route)
            }
            Self.record("StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Create.route) }
            Self.record("StytchContracts1.B2b.Sso.Connections.Delete.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Sso.Connections.Delete.route) }
            Self.record("StytchContracts1.B2b.Sso.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Sso.Authenticate.Create.route) }
            Self.record("StytchContracts1.B2b.Sso.Oidc.Connections.Update.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Sso.Oidc.Connections.Update.route) }
            Self.record("StytchContracts1.B2b.Sso.Oidc.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Sso.Oidc.Create.route) }
            Self.record("StytchContracts1.B2b.Sso.Saml.Connections.Url.Update.route", expected: 4) { Benchmark.consume(StytchContracts1.B2b.Sso.Saml.Connections.Url.Update.route) }
            Self.record("StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates.Delete.route", expected: 4) {
                Benchmark.consume(StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates.Delete.route)
            }
            Self.record("StytchContracts1.B2b.Sso.Saml.Connections.EncryptionPrivateKeys.Delete.route", expected: 4) {
                Benchmark.consume(StytchContracts1.B2b.Sso.Saml.Connections.EncryptionPrivateKeys.Delete.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("StytchContracts1.B2b.Sso.Saml.Connections.Update.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Sso.Saml.Connections.Update.route) }
            Self.record("StytchContracts1.B2b.Sso.Saml.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Sso.Saml.Create.route) }
            Self.record("StytchContracts1.B2b.Sso.External.Connections.Update.route", expected: 3) { Benchmark.consume(StytchContracts1.B2b.Sso.External.Connections.Update.route) }
            Self.record("StytchContracts1.B2b.Sso.External.Create.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Sso.External.Create.route) }
            Self.record("StytchContracts1.B2b.Sso.Get.route", expected: 2) { Benchmark.consume(StytchContracts1.B2b.Sso.Get.route) }
        }
    }
#endif
