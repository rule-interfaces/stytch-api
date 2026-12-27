#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stytch_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("StytchContracts2.Users.Search.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Users.Search.Create.route) }
            Self.record("StytchContracts2.Users.ExchangePrimaryFactor.Replace.route", expected: 3) { Benchmark.consume(StytchContracts2.Users.ExchangePrimaryFactor.Replace.route) }
            Self.record("StytchContracts2.Users.Emails.Delete.route", expected: 2) { Benchmark.consume(StytchContracts2.Users.Emails.Delete.route) }
            Self.record("StytchContracts2.Users.PhoneNumbers.Delete.route", expected: 2) { Benchmark.consume(StytchContracts2.Users.PhoneNumbers.Delete.route) }
            Self.record("StytchContracts2.Users.WebauthnRegistrations.Delete.route", expected: 3) { Benchmark.consume(StytchContracts2.Users.WebauthnRegistrations.Delete.route) }
            Self.record("StytchContracts2.Users.BiometricRegistrations.Delete.route", expected: 3) { Benchmark.consume(StytchContracts2.Users.BiometricRegistrations.Delete.route) }
            Self.record("StytchContracts2.Users.Totps.Delete.route", expected: 2) { Benchmark.consume(StytchContracts2.Users.Totps.Delete.route) }
            Self.record("StytchContracts2.Users.CryptoWallets.Delete.route", expected: 2) { Benchmark.consume(StytchContracts2.Users.CryptoWallets.Delete.route) }
            Self.record("StytchContracts2.Users.Passwords.Delete.route", expected: 2) { Benchmark.consume(StytchContracts2.Users.Passwords.Delete.route) }
            Self.record("StytchContracts2.Users.Oauth.Delete.route", expected: 2) { Benchmark.consume(StytchContracts2.Users.Oauth.Delete.route) }
            Self.record("StytchContracts2.Users.ExternalId.Delete.route", expected: 4) { Benchmark.consume(StytchContracts2.Users.ExternalId.Delete.route) }
            Self.record("StytchContracts2.Users.ConnectedApps.Get.route", expected: 3) { Benchmark.consume(StytchContracts2.Users.ConnectedApps.Get.route) }
            Self.record("StytchContracts2.Users.ConnectedApps.Revoke.route", expected: 4) { Benchmark.consume(StytchContracts2.Users.ConnectedApps.Revoke.route) }
            Self.record("StytchContracts2.Users.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Users.Create.route) }
            Self.record("StytchContracts2.Users.Get.route", expected: 2) { Benchmark.consume(StytchContracts2.Users.Get.route) }
            Self.record("StytchContracts2.Users.Update.route", expected: 2) { Benchmark.consume(StytchContracts2.Users.Update.route) }
            Self.record("StytchContracts2.Users.Delete.route", expected: 2) { Benchmark.consume(StytchContracts2.Users.Delete.route) }
            Self.record("StytchContracts2.Sessions.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Sessions.Authenticate.Create.route) }
            Self.record("StytchContracts2.Sessions.Revoke.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Sessions.Revoke.Create.route) }
            Self.record("StytchContracts2.Sessions.Migrate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Sessions.Migrate.Create.route) }
            Self.record("StytchContracts2.Sessions.ExchangeAccessToken.Create.route", expected: 3) { Benchmark.consume(StytchContracts2.Sessions.ExchangeAccessToken.Create.route) }
            Self.record("StytchContracts2.Sessions.Jwks.Get.route", expected: 2) { Benchmark.consume(StytchContracts2.Sessions.Jwks.Get.route) }
            Self.record("StytchContracts2.Sessions.Attest.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Sessions.Attest.Create.route) }
            Self.record("StytchContracts2.Sessions.Get.route", expected: 2) { Benchmark.consume(StytchContracts2.Sessions.Get.route) }
            Self.record("StytchContracts2.Rbac.Policy.Get.route", expected: 2) { Benchmark.consume(StytchContracts2.Rbac.Policy.Get.route) }
            Self.record("StytchContracts2.CryptoWallets.Authenticate.Start.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.CryptoWallets.Authenticate.Start.Create.route) }
            Self.record("StytchContracts2.CryptoWallets.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.CryptoWallets.Authenticate.Create.route) }
            Self.record("StytchContracts2.Debug.Whoami.Get.route", expected: 2) { Benchmark.consume(StytchContracts2.Debug.Whoami.Get.route) }
            Self.record("StytchContracts2.Fingerprint.Lookup.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Fingerprint.Lookup.Create.route) }
            Self.record("StytchContracts2.Rules.Set.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Rules.Set.Create.route) }
            Self.record("StytchContracts2.Rules.List.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Rules.List.Create.route) }
            Self.record("StytchContracts2.VerdictReasons.Override.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.VerdictReasons.Override.Create.route) }
            Self.record("StytchContracts2.VerdictReasons.List.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.VerdictReasons.List.Create.route) }
            Self.record("StytchContracts2.Email.Risk.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Email.Risk.Create.route) }
            Self.record("StytchContracts2.Idp.Oauth.Authorize.Start.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Idp.Oauth.Authorize.Start.Create.route) }
            Self.record("StytchContracts2.Idp.Oauth.Authorize.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Idp.Oauth.Authorize.Create.route) }
            Self.record("StytchContracts2.Impersonation.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Impersonation.Authenticate.Create.route) }
            Self.record("StytchContracts2.M2m.Clients.Search.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.M2m.Clients.Search.Create.route) }
            Self.record("StytchContracts2.M2m.Clients.Secrets.Rotate.Start.Create.route", expected: 3) { Benchmark.consume(StytchContracts2.M2m.Clients.Secrets.Rotate.Start.Create.route) }
            Self.record("StytchContracts2.M2m.Clients.Secrets.Rotate.Cancel.Create.route", expected: 3) { Benchmark.consume(StytchContracts2.M2m.Clients.Secrets.Rotate.Cancel.Create.route) }
            Self.record("StytchContracts2.M2m.Clients.Secrets.Rotate.Create.route", expected: 3) { Benchmark.consume(StytchContracts2.M2m.Clients.Secrets.Rotate.Create.route) }
            Self.record("StytchContracts2.M2m.Clients.Get.route", expected: 2) { Benchmark.consume(StytchContracts2.M2m.Clients.Get.route) }
            Self.record("StytchContracts2.M2m.Clients.Update.route", expected: 2) { Benchmark.consume(StytchContracts2.M2m.Clients.Update.route) }
            Self.record("StytchContracts2.M2m.Clients.Delete.route", expected: 2) { Benchmark.consume(StytchContracts2.M2m.Clients.Delete.route) }
            Self.record("StytchContracts2.M2m.Clients.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.M2m.Clients.Create.route) }
            Self.record("StytchContracts2.MagicLinks.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.MagicLinks.Authenticate.Create.route) }
            Self.record("StytchContracts2.MagicLinks.Email.Send.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.MagicLinks.Email.Send.Create.route) }
            Self.record("StytchContracts2.MagicLinks.Email.LoginOrCreate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.MagicLinks.Email.LoginOrCreate.Create.route) }
            Self.record("StytchContracts2.MagicLinks.Email.Invite.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.MagicLinks.Email.Invite.Create.route) }
            Self.record("StytchContracts2.MagicLinks.Email.RevokeInvite.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.MagicLinks.Email.RevokeInvite.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("StytchContracts2.MagicLinks.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.MagicLinks.Create.route) }
            Self.record("StytchContracts2.Passwords.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Passwords.Authenticate.Create.route) }
            Self.record("StytchContracts2.Passwords.StrengthCheck.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Passwords.StrengthCheck.Create.route) }
            Self.record("StytchContracts2.Passwords.Migrate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Passwords.Migrate.Create.route) }
            Self.record("StytchContracts2.Passwords.Email.Reset.Start.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Passwords.Email.Reset.Start.Create.route) }
            Self.record("StytchContracts2.Passwords.Email.Reset.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Passwords.Email.Reset.Create.route) }
            Self.record("StytchContracts2.Passwords.ExistingPassword.Reset.Create.route", expected: 3) { Benchmark.consume(StytchContracts2.Passwords.ExistingPassword.Reset.Create.route) }
            Self.record("StytchContracts2.Passwords.Session.Reset.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Passwords.Session.Reset.Create.route) }
            Self.record("StytchContracts2.Passwords.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Passwords.Create.route) }
            Self.record("StytchContracts2.Oauth.Attach.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Oauth.Attach.Create.route) }
            Self.record("StytchContracts2.Oauth.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Oauth.Authenticate.Create.route) }
            Self.record("StytchContracts2.Otps.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Otps.Authenticate.Create.route) }
            Self.record("StytchContracts2.Otps.Sms.Send.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Otps.Sms.Send.Create.route) }
            Self.record("StytchContracts2.Otps.Sms.LoginOrCreate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Otps.Sms.LoginOrCreate.Create.route) }
            Self.record("StytchContracts2.Otps.Whatsapp.Send.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Otps.Whatsapp.Send.Create.route) }
            Self.record("StytchContracts2.Otps.Whatsapp.LoginOrCreate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Otps.Whatsapp.LoginOrCreate.Create.route) }
            Self.record("StytchContracts2.Otps.Email.Send.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Otps.Email.Send.Create.route) }
            Self.record("StytchContracts2.Otps.Email.LoginOrCreate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Otps.Email.LoginOrCreate.Create.route) }
            Self.record("StytchContracts2.Projects.Metrics.Get.route", expected: 2) { Benchmark.consume(StytchContracts2.Projects.Metrics.Get.route) }
            Self.record("StytchContracts2.Totps.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Totps.Authenticate.Create.route) }
            Self.record("StytchContracts2.Totps.RecoveryCodes.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Totps.RecoveryCodes.Create.route) }
            Self.record("StytchContracts2.Totps.Recover.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Totps.Recover.Create.route) }
            Self.record("StytchContracts2.Totps.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Totps.Create.route) }
            Self.record("StytchContracts2.Webauthn.Register.Start.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Webauthn.Register.Start.Create.route) }
            Self.record("StytchContracts2.Webauthn.Register.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Webauthn.Register.Create.route) }
            Self.record("StytchContracts2.Webauthn.Authenticate.Start.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Webauthn.Authenticate.Start.Create.route) }
            Self.record("StytchContracts2.Webauthn.Authenticate.Create.route", expected: 2) { Benchmark.consume(StytchContracts2.Webauthn.Authenticate.Create.route) }
            Self.record("StytchContracts2.Webauthn.Credentials.Get.route", expected: 2) { Benchmark.consume(StytchContracts2.Webauthn.Credentials.Get.route) }
            Self.record("StytchContracts2.Webauthn.Update.route", expected: 2) { Benchmark.consume(StytchContracts2.Webauthn.Update.route) }
        }
    }
#endif
