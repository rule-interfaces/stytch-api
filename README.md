# stytch-api

An unofficial interface for the Stytch API. Not affiliated with or endorsed by Stytch.

An unofficial interface for the Stytch API.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/stytch-api", branch: "main")`
- `.product(name: "Stytch", package: "stytch-api")`
- `.product(name: "Stytch HTTP Client", package: "stytch-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Stytch Test Support", package: "stytch-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Stytch` (library)
- `Stytch HTTP Client` (library)
- `Stytch Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Stytch

- `Stytch.API` (typealias)
- `Stytch.Path` (struct)
- `Stytch.Path.B2b` (struct)
- `Stytch.Path.B2b.Discovery` (struct)
- `Stytch.Path.B2b.Discovery.IntermediateSessions` (struct)
- `Stytch.Path.B2b.Discovery.IntermediateSessions.Exchange` (struct)
- `Stytch.Path.B2b.Discovery.Organizations` (struct)
- `Stytch.Path.B2b.Discovery.Organizations.Create` (struct)
- `Stytch.Path.B2b.Idp` (struct)
- `Stytch.Path.B2b.Idp.Oauth` (struct)
- `Stytch.Path.B2b.Idp.Oauth.Authorize` (struct)
- `Stytch.Path.B2b.Idp.Oauth.Authorize.Start` (struct)
- `Stytch.Path.B2b.Impersonation` (struct)
- `Stytch.Path.B2b.Impersonation.Authenticate` (struct)
- `Stytch.Path.B2b.MagicLinks` (struct)
- `Stytch.Path.B2b.MagicLinks.Authenticate` (struct)
- `Stytch.Path.B2b.MagicLinks.Discovery` (struct)
- `Stytch.Path.B2b.MagicLinks.Discovery.Authenticate` (struct)
- `Stytch.Path.B2b.MagicLinks.Email` (struct)
- `Stytch.Path.B2b.MagicLinks.Email.Discovery` (struct)
- `Stytch.Path.B2b.MagicLinks.Email.Discovery.Send` (struct)
- `Stytch.Path.B2b.MagicLinks.Email.Invite` (struct)
- `Stytch.Path.B2b.MagicLinks.Email.LoginOrSignup` (struct)
- `Stytch.Path.B2b.Oauth` (struct)
- `Stytch.Path.B2b.Oauth.Authenticate` (struct)
- `Stytch.Path.B2b.Oauth.Discovery` (struct)
- `Stytch.Path.B2b.Oauth.Discovery.Authenticate` (struct)
- `Stytch.Path.B2b.Organizations` (struct)
- `Stytch.Path.B2b.Organizations.Item` (struct)
- `Stytch.Path.B2b.Organizations.Item.ConnectedApp` (struct)
- `Stytch.Path.B2b.Organizations.Item.ConnectedApps` (struct)
- `Stytch.Path.B2b.Organizations.Item.ExternalId` (struct)
- `Stytch.Path.B2b.Organizations.Item.Member` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep.ConnectedApp` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep.ConnectedApps` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep.ExternalId` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Github` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Google` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Hubspot` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Microsoft` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep.OauthProviders.Slack` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep.OidcProviders` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep.Reactivate` (struct)
- `Stytch.Path.B2b.Organizations.Item.MemberStep.Totp` (struct)
- `Stytch.Path.B2b.Organizations.Item.Members` (struct)
- `Stytch.Path.B2b.Organizations.Item.Members.MfaPhoneNumber` (struct)
- `Stytch.Path.B2b.Organizations.Item.Members.MfaPhoneNumbers` (struct)
- `Stytch.Path.B2b.Organizations.Item.Members.Password` (struct)
- `Stytch.Path.B2b.Organizations.Item.Members.Passwords` (struct)
- `Stytch.Path.B2b.Organizations.Item.Metrics` (struct)
- `Stytch.Path.B2b.Organizations.Members` (struct)
- `Stytch.Path.B2b.Organizations.Members.Dangerously` (struct)
- `Stytch.Path.B2b.Organizations.Members.DangerouslyGet` (struct)
- `Stytch.Path.B2b.Organizations.Members.Search` (struct)
- `Stytch.Path.B2b.Organizations.Search` (struct)
- `Stytch.Path.B2b.Otps` (struct)
- `Stytch.Path.B2b.Otps.Email` (struct)
- `Stytch.Path.B2b.Otps.Email.Authenticate` (struct)
- `Stytch.Path.B2b.Otps.Email.Discovery` (struct)
- `Stytch.Path.B2b.Otps.Email.Discovery.Authenticate` (struct)
- `Stytch.Path.B2b.Otps.Email.Discovery.Send` (struct)
- `Stytch.Path.B2b.Otps.Email.LoginOrSignup` (struct)
- `Stytch.Path.B2b.Otps.Sms` (struct)
- `Stytch.Path.B2b.Otps.Sms.Authenticate` (struct)
- `Stytch.Path.B2b.Otps.Sms.Send` (struct)
- `Stytch.Path.B2b.Passwords` (struct)
- `Stytch.Path.B2b.Passwords.Authenticate` (struct)
- `Stytch.Path.B2b.Passwords.Discovery` (struct)
- `Stytch.Path.B2b.Passwords.Discovery.Authenticate` (struct)
- `Stytch.Path.B2b.Passwords.Discovery.Email` (struct)
- `Stytch.Path.B2b.Passwords.Discovery.Email.Reset` (struct)
- `Stytch.Path.B2b.Passwords.Discovery.Email.Reset.Start` (struct)
- `Stytch.Path.B2b.Passwords.Email` (struct)
- `Stytch.Path.B2b.Passwords.Email.RequireReset` (struct)
- `Stytch.Path.B2b.Passwords.Email.Reset` (struct)
- `Stytch.Path.B2b.Passwords.Email.Reset.Start` (struct)
- `Stytch.Path.B2b.Passwords.ExistingPassword` (struct)
- `Stytch.Path.B2b.Passwords.ExistingPassword.Reset` (struct)
- `Stytch.Path.B2b.Passwords.Migrate` (struct)
- `Stytch.Path.B2b.Passwords.Session` (struct)
- `Stytch.Path.B2b.Passwords.Session.Reset` (struct)
- `Stytch.Path.B2b.Passwords.StrengthCheck` (struct)
- `Stytch.Path.B2b.Rbac` (struct)
- `Stytch.Path.B2b.Rbac.Organization` (struct)
- `Stytch.Path.B2b.Rbac.Organizations` (struct)
- `Stytch.Path.B2b.Rbac.Policy` (struct)
- `Stytch.Path.B2b.RecoveryCodes` (struct)
- `Stytch.Path.B2b.RecoveryCodes.Recover` (struct)
- `Stytch.Path.B2b.RecoveryCodes.Rotate` (struct)
- `Stytch.Path.B2b.RecoveryCodesStep` (struct)
- `Stytch.Path.B2b.Scim` (struct)
- `Stytch.Path.B2b.Scim.Item` (struct)
- `Stytch.Path.B2b.Scim.Item.Connection` (struct)
- `Stytch.Path.B2b.Scim.Item.ConnectionStep` (struct)
- `Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate` (struct)
- `Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate.Cancel` (struct)
- `Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate.Complete` (struct)
- `Stytch.Path.B2b.Scim.Item.ConnectionStep.Rotate.Start` (struct)
- `Stytch.Path.B2b.Sessions` (struct)
- `Stytch.Path.B2b.Sessions.Attest` (struct)
- `Stytch.Path.B2b.Sessions.Authenticate` (struct)
- `Stytch.Path.B2b.Sessions.Exchange` (struct)
- `Stytch.Path.B2b.Sessions.ExchangeAccessToken` (struct)
- `Stytch.Path.B2b.Sessions.Jwks` (struct)
- `Stytch.Path.B2b.Sessions.JwksStep` (struct)
- `Stytch.Path.B2b.Sessions.Migrate` (struct)
- `Stytch.Path.B2b.Sessions.Revoke` (struct)
- `Stytch.Path.B2b.Sso` (struct)
- `Stytch.Path.B2b.Sso.Authenticate` (struct)
- `Stytch.Path.B2b.Sso.External` (struct)
- `Stytch.Path.B2b.Sso.External.Item` (struct)
- `Stytch.Path.B2b.Sso.External.Item.Connection` (struct)
- `Stytch.Path.B2b.Sso.External.Item.Connections` (struct)
- `Stytch.Path.B2b.Sso.Item` (struct)
- `Stytch.Path.B2b.Sso.Item.Connection` (struct)
- `Stytch.Path.B2b.Sso.Item.Connections` (struct)
- `Stytch.Path.B2b.Sso.Oidc` (struct)
- `Stytch.Path.B2b.Sso.Oidc.Item` (struct)
- `Stytch.Path.B2b.Sso.Oidc.Item.Connection` (struct)
- `Stytch.Path.B2b.Sso.Oidc.Item.Connections` (struct)
- `Stytch.Path.B2b.Sso.Saml` (struct)
- `Stytch.Path.B2b.Sso.Saml.Item` (struct)
- `Stytch.Path.B2b.Sso.Saml.Item.Connection` (struct)
- `Stytch.Path.B2b.Sso.Saml.Item.Connection.Certificate` (struct)
- `Stytch.Path.B2b.Sso.Saml.Item.Connection.EncryptionPrivateKeys` (struct)
- `Stytch.Path.B2b.Sso.Saml.Item.Connection.PrivateKey` (struct)
- `Stytch.Path.B2b.Sso.Saml.Item.Connection.Url` (struct)
- `Stytch.Path.B2b.Sso.Saml.Item.Connection.VerificationCertificates` (struct)
- `Stytch.Path.B2b.Sso.Saml.Item.Connections` (struct)
- `Stytch.Path.B2b.Totp` (struct)
- `Stytch.Path.B2b.Totp.Authenticate` (struct)
- `Stytch.Path.B2b.Totp.Migrate` (struct)
- `Stytch.Path.ConnectedApps` (struct)
- `Stytch.Path.ConnectedApps.Client` (struct)
- `Stytch.Path.ConnectedApps.Client.Secrets` (struct)
- `Stytch.Path.ConnectedApps.Client.Secrets.Rotate` (struct)
- `Stytch.Path.ConnectedApps.Client.Secrets.Rotate.Cancel` (struct)
- `Stytch.Path.ConnectedApps.Client.Secrets.Rotate.Start` (struct)
- `Stytch.Path.ConnectedApps.Clients` (struct)
- `Stytch.Path.ConnectedApps.Clients.Search` (struct)
- `Stytch.Path.CryptoWallets` (struct)
- `Stytch.Path.CryptoWallets.Authenticate` (struct)
- `Stytch.Path.CryptoWallets.Authenticate.Start` (struct)
- `Stytch.Path.Debug` (struct)
- `Stytch.Path.Debug.Whoami` (struct)
- `Stytch.Path.Email` (struct)
- `Stytch.Path.Email.Risk` (struct)
- `Stytch.Path.Fingerprint` (struct)
- `Stytch.Path.Fingerprint.Lookup` (struct)
- `Stytch.Path.Idp` (struct)
- `Stytch.Path.Idp.Oauth` (struct)
- `Stytch.Path.Idp.Oauth.Authorize` (struct)
- `Stytch.Path.Idp.Oauth.Authorize.Start` (struct)
- `Stytch.Path.Impersonation` (struct)
- `Stytch.Path.Impersonation.Authenticate` (struct)
- `Stytch.Path.M2m` (struct)
- `Stytch.Path.M2m.Client` (struct)
- `Stytch.Path.M2m.Client.Secrets` (struct)
- `Stytch.Path.M2m.Client.Secrets.Rotate` (struct)
- `Stytch.Path.M2m.Client.Secrets.Rotate.Cancel` (struct)
- `Stytch.Path.M2m.Client.Secrets.Rotate.Start` (struct)
- `Stytch.Path.M2m.Clients` (struct)
- `Stytch.Path.M2m.Clients.Search` (struct)
- `Stytch.Path.MagicLinks` (struct)
- `Stytch.Path.MagicLinks.Authenticate` (struct)
- `Stytch.Path.MagicLinks.Email` (struct)
- `Stytch.Path.MagicLinks.Email.Invite` (struct)
- `Stytch.Path.MagicLinks.Email.LoginOrCreate` (struct)
- `Stytch.Path.MagicLinks.Email.RevokeInvite` (struct)
- `Stytch.Path.MagicLinks.Email.Send` (struct)
- `Stytch.Path.Oauth` (struct)
- `Stytch.Path.Oauth.Attach` (struct)
- `Stytch.Path.Oauth.Authenticate` (struct)
- `Stytch.Path.Otps` (struct)
- `Stytch.Path.Otps.Authenticate` (struct)
- `Stytch.Path.Otps.Email` (struct)
- `Stytch.Path.Otps.Email.LoginOrCreate` (struct)
- `Stytch.Path.Otps.Email.Send` (struct)
- `Stytch.Path.Otps.Sms` (struct)
- `Stytch.Path.Otps.Sms.LoginOrCreate` (struct)
- `Stytch.Path.Otps.Sms.Send` (struct)
- `Stytch.Path.Otps.Whatsapp` (struct)
- `Stytch.Path.Otps.Whatsapp.LoginOrCreate` (struct)
- `Stytch.Path.Otps.Whatsapp.Send` (struct)
- `Stytch.Path.Passwords` (struct)
- `Stytch.Path.Passwords.Authenticate` (struct)
- `Stytch.Path.Passwords.Email` (struct)
- `Stytch.Path.Passwords.Email.Reset` (struct)
- `Stytch.Path.Passwords.Email.Reset.Start` (struct)
- `Stytch.Path.Passwords.ExistingPassword` (struct)
- `Stytch.Path.Passwords.ExistingPassword.Reset` (struct)
- `Stytch.Path.Passwords.Migrate` (struct)
- `Stytch.Path.Passwords.Session` (struct)
- `Stytch.Path.Passwords.Session.Reset` (struct)
- `Stytch.Path.Passwords.StrengthCheck` (struct)
- `Stytch.Path.Projects` (struct)
- `Stytch.Path.Projects.Metrics` (struct)
- `Stytch.Path.Rbac` (struct)
- `Stytch.Path.Rbac.Policy` (struct)
- `Stytch.Path.Rules` (struct)
- `Stytch.Path.Rules.List` (struct)
- `Stytch.Path.Rules.Set` (struct)
- `Stytch.Path.Sessions` (struct)
- `Stytch.Path.Sessions.Attest` (struct)
- `Stytch.Path.Sessions.Authenticate` (struct)
- `Stytch.Path.Sessions.ExchangeAccessToken` (struct)
- `Stytch.Path.Sessions.Jwks` (struct)
- `Stytch.Path.Sessions.JwksStep` (struct)
- `Stytch.Path.Sessions.Migrate` (struct)
- `Stytch.Path.Sessions.Revoke` (struct)
- `Stytch.Path.Totps` (struct)
- `Stytch.Path.Totps.Authenticate` (struct)
- `Stytch.Path.Totps.Recover` (struct)
- `Stytch.Path.Totps.RecoveryCodes` (struct)
- `Stytch.Path.User` (struct)
- `Stytch.Path.User.ConnectedApp` (struct)
- `Stytch.Path.User.ConnectedApps` (struct)
- `Stytch.Path.User.ExchangePrimaryFactor` (struct)
- `Stytch.Path.User.ExternalId` (struct)
- `Stytch.Path.Users` (struct)
- `Stytch.Path.Users.BiometricRegistration` (struct)
- `Stytch.Path.Users.BiometricRegistrations` (struct)
- `Stytch.Path.Users.CryptoWallet` (struct)
- `Stytch.Path.Users.CryptoWallets` (struct)
- `Stytch.Path.Users.Email` (struct)
- `Stytch.Path.Users.Emails` (struct)
- `Stytch.Path.Users.Oauth` (struct)
- `Stytch.Path.Users.OauthUserRegistration` (struct)
- `Stytch.Path.Users.Password` (struct)
- `Stytch.Path.Users.Passwords` (struct)
- `Stytch.Path.Users.Phone` (struct)
- `Stytch.Path.Users.PhoneNumbers` (struct)
- `Stytch.Path.Users.Search` (struct)
- `Stytch.Path.Users.Totp` (struct)
- `Stytch.Path.Users.Totps` (struct)
- `Stytch.Path.Users.WebauthnRegistration` (struct)
- `Stytch.Path.Users.WebauthnRegistrations` (struct)
- `Stytch.Path.VerdictReasons` (struct)
- `Stytch.Path.VerdictReasons.List` (struct)
- `Stytch.Path.VerdictReasons.Override` (struct)
- `Stytch.Path.Webauthn` (struct)
- `Stytch.Path.Webauthn.Authenticate` (struct)
- `Stytch.Path.Webauthn.Authenticate.Start` (struct)
- `Stytch.Path.Webauthn.Credentials` (struct)
- `Stytch.Path.Webauthn.CredentialsStep` (struct)
- `Stytch.Path.Webauthn.Register` (struct)
- `Stytch.Path.Webauthn.Register.Start` (struct)
- `Stytch.Path.WebauthnRegistration` (struct)
- `StytchContracts` (enum)
- `StytchContracts.API` (struct)
- `StytchContracts.API.B2b` (typealias)
- `StytchContracts.API.ConnectedApps` (typealias)
- `StytchContracts.API.CryptoWallets` (typealias)
- `StytchContracts.API.Debug` (typealias)
- `StytchContracts.API.Email` (typealias)
- `StytchContracts.API.Fingerprint` (typealias)
- `StytchContracts.API.Idp` (typealias)
- `StytchContracts.API.Impersonation` (typealias)
- `StytchContracts.API.Interface` (protocol)
- `StytchContracts.API.M2m` (typealias)
- `StytchContracts.API.MagicLinks` (typealias)
- `StytchContracts.API.Oauth` (typealias)
- `StytchContracts.API.Otps` (typealias)
- `StytchContracts.API.Passwords` (typealias)
- `StytchContracts.API.Projects` (typealias)
- `StytchContracts.API.Rbac` (typealias)
- `StytchContracts.API.Rules` (typealias)
- `StytchContracts.API.Sessions` (typealias)
- `StytchContracts.API.Totps` (typealias)
- `StytchContracts.API.Users` (typealias)
- `StytchContracts.API.VerdictReasons` (typealias)
- `StytchContracts.API.Webauthn` (typealias)

### Stytch_Contracts_1

- `498` (generated declarations)

### Stytch_Contracts_2

- `313` (generated declarations)

### Stytch_Test_Support

- `StytchContracts.API.Laws` (enum)

### Stytch_Types

- `385` (generated declarations)

## Operations

### `StytchContracts1.B2b.Discovery.IntermediateSessions.Exchange`

- `create(_:)`: `POST /v1/b2b/discovery/intermediate_sessions/exchange`

### `StytchContracts1.B2b.Discovery.Organizations`

- `list(_:)`: `POST /v1/b2b/discovery/organizations`

### `StytchContracts1.B2b.Discovery.Organizations.Create`

- `create(_:)`: `POST /v1/b2b/discovery/organizations/create`

### `StytchContracts1.B2b.Idp.Oauth.Authorize`

- `create(_:)`: `POST /v1/b2b/idp/oauth/authorize`

### `StytchContracts1.B2b.Idp.Oauth.Authorize.Start`

- `create(_:)`: `POST /v1/b2b/idp/oauth/authorize/start`

### `StytchContracts1.B2b.Impersonation.Authenticate`

- `create(_:)`: `POST /v1/b2b/impersonation/authenticate`

### `StytchContracts1.B2b.MagicLinks.Authenticate`

- `create(_:)`: `POST /v1/b2b/magic_links/authenticate`

### `StytchContracts1.B2b.MagicLinks.Discovery.Authenticate`

- `create(_:)`: `POST /v1/b2b/magic_links/discovery/authenticate`

### `StytchContracts1.B2b.MagicLinks.Email.Discovery.Send`

- `create(_:)`: `POST /v1/b2b/magic_links/email/discovery/send`

### `StytchContracts1.B2b.MagicLinks.Email.Invite`

- `create(_:_:)`: `POST /v1/b2b/magic_links/email/invite`

### `StytchContracts1.B2b.MagicLinks.Email.LoginOrSignup`

- `create(_:)`: `POST /v1/b2b/magic_links/email/login_or_signup`

### `StytchContracts1.B2b.Oauth.Authenticate`

- `create(_:)`: `POST /v1/b2b/oauth/authenticate`

### `StytchContracts1.B2b.Oauth.Discovery.Authenticate`

- `create(_:)`: `POST /v1/b2b/oauth/discovery/authenticate`

### `StytchContracts1.B2b.Organizations`

- `create(_:)`: `POST /v1/b2b/organizations`
- `get(organizationId:)`: `GET /v1/b2b/organizations/{organizationId}`
- `update(organizationId:_:_:)`: `PUT /v1/b2b/organizations/{organizationId}`
- `delete(organizationId:_:)`: `DELETE /v1/b2b/organizations/{organizationId}`

### `StytchContracts1.B2b.Organizations.ConnectedApps`

- `get(organizationId:_:)`: `GET /v1/b2b/organizations/{organizationId}/connected_apps`
- `get(organizationId:connectedAppId:_:)`: `GET /v1/b2b/organizations/{organizationId}/connected_apps/{connectedAppId}`

### `StytchContracts1.B2b.Organizations.ExternalId`

- `delete(organizationId:_:)`: `DELETE /v1/b2b/organizations/{organizationId}/external_id`

### `StytchContracts1.B2b.Organizations.Member`

- `get(organizationId:_:)`: `GET /v1/b2b/organizations/{organizationId}/member`

### `StytchContracts1.B2b.Organizations.Members`

- `update(organizationId:memberId:_:_:)`: `PUT /v1/b2b/organizations/{organizationId}/members/{memberId}`
- `delete(organizationId:memberId:_:)`: `DELETE /v1/b2b/organizations/{organizationId}/members/{memberId}`
- `unlinkRetiredEmail(organizationId:memberId:_:_:)`: `POST /v1/b2b/organizations/{organizationId}/members/{memberId}/unlink_retired_email`
- `startEmailUpdate(organizationId:memberId:_:_:)`: `POST /v1/b2b/organizations/{organizationId}/members/{memberId}/start_email_update`
- `create(organizationId:_:_:)`: `POST /v1/b2b/organizations/{organizationId}/members`

### `StytchContracts1.B2b.Organizations.Members.ConnectedApps`

- `get(organizationId:memberId:_:)`: `GET /v1/b2b/organizations/{organizationId}/members/{memberId}/connected_apps`
- `revoke(organizationId:memberId:connectedAppId:_:_:)`: `POST /v1/b2b/organizations/{organizationId}/members/{memberId}/connected_apps/{connectedAppId}/revoke`

### `StytchContracts1.B2b.Organizations.Members.DangerouslyGet`

- `get(memberId:_:)`: `GET /v1/b2b/organizations/members/dangerously_get/{memberId}`

### `StytchContracts1.B2b.Organizations.Members.ExternalId`

- `delete(organizationId:memberId:_:)`: `DELETE /v1/b2b/organizations/{organizationId}/members/{memberId}/external_id`

### `StytchContracts1.B2b.Organizations.Members.MfaPhoneNumbers`

- `delete(organizationId:memberId:_:)`: `DELETE /v1/b2b/organizations/{organizationId}/members/mfa_phone_numbers/{memberId}`

### `StytchContracts1.B2b.Organizations.Members.OauthProviders.Github`

- `get(organizationId:memberId:_:)`: `GET /v1/b2b/organizations/{organizationId}/members/{memberId}/oauth_providers/github`

### `StytchContracts1.B2b.Organizations.Members.OauthProviders.Google`

- `get(organizationId:memberId:_:)`: `GET /v1/b2b/organizations/{organizationId}/members/{memberId}/oauth_providers/google`

### `StytchContracts1.B2b.Organizations.Members.OauthProviders.Hubspot`

- `get(organizationId:memberId:_:)`: `GET /v1/b2b/organizations/{organizationId}/members/{memberId}/oauth_providers/hubspot`

### `StytchContracts1.B2b.Organizations.Members.OauthProviders.Microsoft`

- `get(organizationId:memberId:_:)`: `GET /v1/b2b/organizations/{organizationId}/members/{memberId}/oauth_providers/microsoft`

### `StytchContracts1.B2b.Organizations.Members.OauthProviders.Slack`

- `get(organizationId:memberId:)`: `GET /v1/b2b/organizations/{organizationId}/members/{memberId}/oauth_providers/slack`

### `StytchContracts1.B2b.Organizations.Members.OidcProviders`

- `get(organizationId:memberId:_:)`: `GET /v1/b2b/organizations/{organizationId}/members/{memberId}/oidc_providers`

### `StytchContracts1.B2b.Organizations.Members.Passwords`

- `delete(organizationId:memberPasswordId:_:)`: `DELETE /v1/b2b/organizations/{organizationId}/members/passwords/{memberPasswordId}`

### `StytchContracts1.B2b.Organizations.Members.Reactivate`

- `replace(organizationId:memberId:_:_:)`: `PUT /v1/b2b/organizations/{organizationId}/members/{memberId}/reactivate`

### `StytchContracts1.B2b.Organizations.Members.Search`

- `create(_:_:)`: `POST /v1/b2b/organizations/members/search`

### `StytchContracts1.B2b.Organizations.Members.Totp`

- `delete(organizationId:memberId:_:)`: `DELETE /v1/b2b/organizations/{organizationId}/members/{memberId}/totp`

### `StytchContracts1.B2b.Organizations.Metrics`

- `get(organizationId:)`: `GET /v1/b2b/organizations/{organizationId}/metrics`

### `StytchContracts1.B2b.Organizations.Search`

- `create(_:)`: `POST /v1/b2b/organizations/search`

### `StytchContracts1.B2b.Otps.Email.Authenticate`

- `create(_:)`: `POST /v1/b2b/otps/email/authenticate`

### `StytchContracts1.B2b.Otps.Email.Discovery.Authenticate`

- `create(_:)`: `POST /v1/b2b/otps/email/discovery/authenticate`

### `StytchContracts1.B2b.Otps.Email.Discovery.Send`

- `create(_:)`: `POST /v1/b2b/otps/email/discovery/send`

### `StytchContracts1.B2b.Otps.Email.LoginOrSignup`

- `create(_:)`: `POST /v1/b2b/otps/email/login_or_signup`

### `StytchContracts1.B2b.Otps.Sms.Authenticate`

- `create(_:)`: `POST /v1/b2b/otps/sms/authenticate`

### `StytchContracts1.B2b.Otps.Sms.Send`

- `create(_:)`: `POST /v1/b2b/otps/sms/send`

### `StytchContracts1.B2b.Passwords.Authenticate`

- `create(_:)`: `POST /v1/b2b/passwords/authenticate`

### `StytchContracts1.B2b.Passwords.Discovery.Authenticate`

- `create(_:)`: `POST /v1/b2b/passwords/discovery/authenticate`

### `StytchContracts1.B2b.Passwords.Discovery.Email.Reset`

- `create(_:)`: `POST /v1/b2b/passwords/discovery/email/reset`

### `StytchContracts1.B2b.Passwords.Discovery.Email.Reset.Start`

- `create(_:)`: `POST /v1/b2b/passwords/discovery/email/reset/start`

### `StytchContracts1.B2b.Passwords.Email.RequireReset`

- `create(_:_:)`: `POST /v1/b2b/passwords/email/require_reset`

### `StytchContracts1.B2b.Passwords.Email.Reset`

- `create(_:)`: `POST /v1/b2b/passwords/email/reset`

### `StytchContracts1.B2b.Passwords.Email.Reset.Start`

- `create(_:)`: `POST /v1/b2b/passwords/email/reset/start`

### `StytchContracts1.B2b.Passwords.ExistingPassword.Reset`

- `create(_:)`: `POST /v1/b2b/passwords/existing_password/reset`

### `StytchContracts1.B2b.Passwords.Migrate`

- `create(_:)`: `POST /v1/b2b/passwords/migrate`

### `StytchContracts1.B2b.Passwords.Session.Reset`

- `create(_:)`: `POST /v1/b2b/passwords/session/reset`

### `StytchContracts1.B2b.Passwords.StrengthCheck`

- `create(_:)`: `POST /v1/b2b/passwords/strength_check`

### `StytchContracts1.B2b.Rbac.Organizations`

- `get(organizationId:)`: `GET /v1/b2b/rbac/organizations/{organizationId}`
- `replace(organizationId:_:)`: `PUT /v1/b2b/rbac/organizations/{organizationId}`

### `StytchContracts1.B2b.Rbac.Policy`

- `get()`: `GET /v1/b2b/rbac/policy`

### `StytchContracts1.B2b.RecoveryCodes`

- `get(organizationId:memberId:)`: `GET /v1/b2b/recovery_codes/{organizationId}/{memberId}`

### `StytchContracts1.B2b.RecoveryCodes.Recover`

- `create(_:)`: `POST /v1/b2b/recovery_codes/recover`

### `StytchContracts1.B2b.RecoveryCodes.Rotate`

- `create(_:)`: `POST /v1/b2b/recovery_codes/rotate`

### `StytchContracts1.B2b.Scim.Connection`

- `groups(organizationId:connectionId:_:_:)`: `GET /v1/b2b/scim/{organizationId}/connection/{connectionId}`
- `update(organizationId:connectionId:_:_:)`: `PUT /v1/b2b/scim/{organizationId}/connection/{connectionId}`
- `delete(organizationId:connectionId:_:)`: `DELETE /v1/b2b/scim/{organizationId}/connection/{connectionId}`
- `get(organizationId:_:)`: `GET /v1/b2b/scim/{organizationId}/connection`
- `create(organizationId:_:_:)`: `POST /v1/b2b/scim/{organizationId}/connection`

### `StytchContracts1.B2b.Scim.Connection.Rotate.Cancel`

- `create(organizationId:connectionId:_:_:)`: `POST /v1/b2b/scim/{organizationId}/connection/{connectionId}/rotate/cancel`

### `StytchContracts1.B2b.Scim.Connection.Rotate.Complete`

- `create(organizationId:connectionId:_:_:)`: `POST /v1/b2b/scim/{organizationId}/connection/{connectionId}/rotate/complete`

### `StytchContracts1.B2b.Scim.Connection.Rotate.Start`

- `create(organizationId:connectionId:_:_:)`: `POST /v1/b2b/scim/{organizationId}/connection/{connectionId}/rotate/start`

### `StytchContracts1.B2b.Sessions`

- `get(_:)`: `GET /v1/b2b/sessions`

### `StytchContracts1.B2b.Sessions.Attest`

- `create(_:)`: `POST /v1/b2b/sessions/attest`

### `StytchContracts1.B2b.Sessions.Authenticate`

- `create(_:)`: `POST /v1/b2b/sessions/authenticate`

### `StytchContracts1.B2b.Sessions.Exchange`

- `create(_:)`: `POST /v1/b2b/sessions/exchange`

### `StytchContracts1.B2b.Sessions.ExchangeAccessToken`

- `create(_:)`: `POST /v1/b2b/sessions/exchange_access_token`

### `StytchContracts1.B2b.Sessions.Jwks`

- `get(projectId:)`: `GET /v1/b2b/sessions/jwks/{projectId}`

### `StytchContracts1.B2b.Sessions.Migrate`

- `create(_:)`: `POST /v1/b2b/sessions/migrate`

### `StytchContracts1.B2b.Sessions.Revoke`

- `create(_:_:)`: `POST /v1/b2b/sessions/revoke`

### `StytchContracts1.B2b.Sso`

- `get(organizationId:_:)`: `GET /v1/b2b/sso/{organizationId}`

### `StytchContracts1.B2b.Sso.Authenticate`

- `create(_:)`: `POST /v1/b2b/sso/authenticate`

### `StytchContracts1.B2b.Sso.Connections`

- `delete(organizationId:connectionId:_:)`: `DELETE /v1/b2b/sso/{organizationId}/connections/{connectionId}`

### `StytchContracts1.B2b.Sso.External`

- `create(organizationId:_:_:)`: `POST /v1/b2b/sso/external/{organizationId}`

### `StytchContracts1.B2b.Sso.External.Connections`

- `update(organizationId:connectionId:_:_:)`: `PUT /v1/b2b/sso/external/{organizationId}/connections/{connectionId}`

### `StytchContracts1.B2b.Sso.Oidc`

- `create(organizationId:_:_:)`: `POST /v1/b2b/sso/oidc/{organizationId}`

### `StytchContracts1.B2b.Sso.Oidc.Connections`

- `update(organizationId:connectionId:_:_:)`: `PUT /v1/b2b/sso/oidc/{organizationId}/connections/{connectionId}`

### `StytchContracts1.B2b.Sso.Saml`

- `create(organizationId:_:_:)`: `POST /v1/b2b/sso/saml/{organizationId}`

### `StytchContracts1.B2b.Sso.Saml.Connections`

- `update(organizationId:connectionId:_:_:)`: `PUT /v1/b2b/sso/saml/{organizationId}/connections/{connectionId}`

### `StytchContracts1.B2b.Sso.Saml.Connections.EncryptionPrivateKeys`

- `delete(organizationId:connectionId:privateKeyId:_:)`: `DELETE /v1/b2b/sso/saml/{organizationId}/connections/{connectionId}/encryption_private_keys/{privateKeyId}`

### `StytchContracts1.B2b.Sso.Saml.Connections.Url`

- `update(organizationId:connectionId:_:_:)`: `PUT /v1/b2b/sso/saml/{organizationId}/connections/{connectionId}/url`

### `StytchContracts1.B2b.Sso.Saml.Connections.VerificationCertificates`

- `delete(organizationId:connectionId:certificateId:_:)`: `DELETE /v1/b2b/sso/saml/{organizationId}/connections/{connectionId}/verification_certificates/{certificateId}`

### `StytchContracts1.B2b.Totp`

- `create(_:)`: `POST /v1/b2b/totp`

### `StytchContracts1.B2b.Totp.Authenticate`

- `create(_:)`: `POST /v1/b2b/totp/authenticate`

### `StytchContracts1.B2b.Totp.Migrate`

- `create(_:)`: `POST /v1/b2b/totp/migrate`

### `StytchContracts1.ConnectedApps.Clients`

- `get(clientId:)`: `GET /v1/connected_apps/clients/{clientId}`
- `update(clientId:_:)`: `PUT /v1/connected_apps/clients/{clientId}`
- `delete(clientId:)`: `DELETE /v1/connected_apps/clients/{clientId}`
- `create(_:)`: `POST /v1/connected_apps/clients`

### `StytchContracts1.ConnectedApps.Clients.Search`

- `create(_:)`: `POST /v1/connected_apps/clients/search`

### `StytchContracts1.ConnectedApps.Clients.Secrets.Rotate`

- `create(clientId:_:)`: `POST /v1/connected_apps/clients/{clientId}/secrets/rotate`

### `StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Cancel`

- `create(clientId:_:)`: `POST /v1/connected_apps/clients/{clientId}/secrets/rotate/cancel`

### `StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Start`

- `create(clientId:_:)`: `POST /v1/connected_apps/clients/{clientId}/secrets/rotate/start`

### `StytchContracts2.CryptoWallets.Authenticate`

- `create(_:)`: `POST /v1/crypto_wallets/authenticate`

### `StytchContracts2.CryptoWallets.Authenticate.Start`

- `create(_:)`: `POST /v1/crypto_wallets/authenticate/start`

### `StytchContracts2.Debug.Whoami`

- `get()`: `GET /v1/debug/whoami`

### `StytchContracts2.Email.Risk`

- `create(_:)`: `POST https://telemetry.stytch.com/v1/email/risk`

### `StytchContracts2.Fingerprint.Lookup`

- `create(_:)`: `POST https://telemetry.stytch.com/v1/fingerprint/lookup`

### `StytchContracts2.Idp.Oauth.Authorize`

- `create(_:)`: `POST /v1/idp/oauth/authorize`

### `StytchContracts2.Idp.Oauth.Authorize.Start`

- `create(_:)`: `POST /v1/idp/oauth/authorize/start`

### `StytchContracts2.Impersonation.Authenticate`

- `create(_:)`: `POST /v1/impersonation/authenticate`

### `StytchContracts2.M2m.Clients`

- `get(clientId:)`: `GET /v1/m2m/clients/{clientId}`
- `update(clientId:_:)`: `PUT /v1/m2m/clients/{clientId}`
- `delete(clientId:)`: `DELETE /v1/m2m/clients/{clientId}`
- `create(_:)`: `POST /v1/m2m/clients`

### `StytchContracts2.M2m.Clients.Search`

- `create(_:)`: `POST /v1/m2m/clients/search`

### `StytchContracts2.M2m.Clients.Secrets.Rotate`

- `create(clientId:_:)`: `POST /v1/m2m/clients/{clientId}/secrets/rotate`

### `StytchContracts2.M2m.Clients.Secrets.Rotate.Cancel`

- `create(clientId:_:)`: `POST /v1/m2m/clients/{clientId}/secrets/rotate/cancel`

### `StytchContracts2.M2m.Clients.Secrets.Rotate.Start`

- `create(clientId:_:)`: `POST /v1/m2m/clients/{clientId}/secrets/rotate/start`

### `StytchContracts2.MagicLinks`

- `create(_:)`: `POST /v1/magic_links`

### `StytchContracts2.MagicLinks.Authenticate`

- `create(_:)`: `POST /v1/magic_links/authenticate`

### `StytchContracts2.MagicLinks.Email.Invite`

- `create(_:)`: `POST /v1/magic_links/email/invite`

### `StytchContracts2.MagicLinks.Email.LoginOrCreate`

- `create(_:)`: `POST /v1/magic_links/email/login_or_create`

### `StytchContracts2.MagicLinks.Email.RevokeInvite`

- `create(_:)`: `POST /v1/magic_links/email/revoke_invite`

### `StytchContracts2.MagicLinks.Email.Send`

- `create(_:)`: `POST /v1/magic_links/email/send`

### `StytchContracts2.Oauth.Attach`

- `create(_:)`: `POST /v1/oauth/attach`

### `StytchContracts2.Oauth.Authenticate`

- `create(_:)`: `POST /v1/oauth/authenticate`

### `StytchContracts2.Otps.Authenticate`

- `create(_:)`: `POST /v1/otps/authenticate`

### `StytchContracts2.Otps.Email.LoginOrCreate`

- `create(_:)`: `POST /v1/otps/email/login_or_create`

### `StytchContracts2.Otps.Email.Send`

- `create(_:)`: `POST /v1/otps/email/send`

### `StytchContracts2.Otps.Sms.LoginOrCreate`

- `create(_:)`: `POST /v1/otps/sms/login_or_create`

### `StytchContracts2.Otps.Sms.Send`

- `create(_:)`: `POST /v1/otps/sms/send`

### `StytchContracts2.Otps.Whatsapp.LoginOrCreate`

- `create(_:)`: `POST /v1/otps/whatsapp/login_or_create`

### `StytchContracts2.Otps.Whatsapp.Send`

- `create(_:)`: `POST /v1/otps/whatsapp/send`

### `StytchContracts2.Passwords`

- `create(_:)`: `POST /v1/passwords`

### `StytchContracts2.Passwords.Authenticate`

- `create(_:)`: `POST /v1/passwords/authenticate`

### `StytchContracts2.Passwords.Email.Reset`

- `create(_:)`: `POST /v1/passwords/email/reset`

### `StytchContracts2.Passwords.Email.Reset.Start`

- `create(_:)`: `POST /v1/passwords/email/reset/start`

### `StytchContracts2.Passwords.ExistingPassword.Reset`

- `create(_:)`: `POST /v1/passwords/existing_password/reset`

### `StytchContracts2.Passwords.Migrate`

- `create(_:)`: `POST /v1/passwords/migrate`

### `StytchContracts2.Passwords.Session.Reset`

- `create(_:)`: `POST /v1/passwords/session/reset`

### `StytchContracts2.Passwords.StrengthCheck`

- `create(_:)`: `POST /v1/passwords/strength_check`

### `StytchContracts2.Projects.Metrics`

- `get()`: `GET /v1/projects/metrics`

### `StytchContracts2.Rbac.Policy`

- `get()`: `GET /v1/rbac/policy`

### `StytchContracts2.Rules.List`

- `create(_:)`: `POST https://telemetry.stytch.com/v1/rules/list`

### `StytchContracts2.Rules.Set`

- `create(_:)`: `POST https://telemetry.stytch.com/v1/rules/set`

### `StytchContracts2.Sessions`

- `get(_:)`: `GET /v1/sessions`

### `StytchContracts2.Sessions.Attest`

- `create(_:)`: `POST /v1/sessions/attest`

### `StytchContracts2.Sessions.Authenticate`

- `create(_:)`: `POST /v1/sessions/authenticate`

### `StytchContracts2.Sessions.ExchangeAccessToken`

- `create(_:)`: `POST /v1/sessions/exchange_access_token`

### `StytchContracts2.Sessions.Jwks`

- `get(projectId:)`: `GET /v1/sessions/jwks/{projectId}`

### `StytchContracts2.Sessions.Migrate`

- `create(_:)`: `POST /v1/sessions/migrate`

### `StytchContracts2.Sessions.Revoke`

- `create(_:)`: `POST /v1/sessions/revoke`

### `StytchContracts2.Totps`

- `create(_:)`: `POST /v1/totps`

### `StytchContracts2.Totps.Authenticate`

- `create(_:)`: `POST /v1/totps/authenticate`

### `StytchContracts2.Totps.Recover`

- `create(_:)`: `POST /v1/totps/recover`

### `StytchContracts2.Totps.RecoveryCodes`

- `create(_:)`: `POST /v1/totps/recovery_codes`

### `StytchContracts2.Users`

- `create(_:)`: `POST /v1/users`
- `get(userId:)`: `GET /v1/users/{userId}`
- `update(userId:_:)`: `PUT /v1/users/{userId}`
- `delete(userId:)`: `DELETE /v1/users/{userId}`

### `StytchContracts2.Users.BiometricRegistrations`

- `delete(biometricRegistrationId:)`: `DELETE /v1/users/biometric_registrations/{biometricRegistrationId}`

### `StytchContracts2.Users.ConnectedApps`

- `get(userId:)`: `GET /v1/users/{userId}/connected_apps`
- `revoke(userId:connectedAppId:_:)`: `POST /v1/users/{userId}/connected_apps/{connectedAppId}/revoke`

### `StytchContracts2.Users.CryptoWallets`

- `delete(cryptoWalletId:)`: `DELETE /v1/users/crypto_wallets/{cryptoWalletId}`

### `StytchContracts2.Users.Emails`

- `delete(emailId:)`: `DELETE /v1/users/emails/{emailId}`

### `StytchContracts2.Users.ExchangePrimaryFactor`

- `replace(userId:_:)`: `PUT /v1/users/{userId}/exchange_primary_factor`

### `StytchContracts2.Users.ExternalId`

- `delete(userId:)`: `DELETE /v1/users/{userId}/external_id`

### `StytchContracts2.Users.Oauth`

- `delete(oauthUserRegistrationId:)`: `DELETE /v1/users/oauth/{oauthUserRegistrationId}`

### `StytchContracts2.Users.Passwords`

- `delete(passwordId:)`: `DELETE /v1/users/passwords/{passwordId}`

### `StytchContracts2.Users.PhoneNumbers`

- `delete(phoneId:)`: `DELETE /v1/users/phone_numbers/{phoneId}`

### `StytchContracts2.Users.Search`

- `create(_:)`: `POST /v1/users/search`

### `StytchContracts2.Users.Totps`

- `delete(totpId:)`: `DELETE /v1/users/totps/{totpId}`

### `StytchContracts2.Users.WebauthnRegistrations`

- `delete(webauthnRegistrationId:)`: `DELETE /v1/users/webauthn_registrations/{webauthnRegistrationId}`

### `StytchContracts2.VerdictReasons.List`

- `create(_:)`: `POST https://telemetry.stytch.com/v1/verdict_reasons/list`

### `StytchContracts2.VerdictReasons.Override`

- `create(_:)`: `POST https://telemetry.stytch.com/v1/verdict_reasons/override`

### `StytchContracts2.Webauthn`

- `update(webauthnRegistrationId:_:)`: `PUT /v1/webauthn/{webauthnRegistrationId}`

### `StytchContracts2.Webauthn.Authenticate`

- `create(_:)`: `POST /v1/webauthn/authenticate`

### `StytchContracts2.Webauthn.Authenticate.Start`

- `create(_:)`: `POST /v1/webauthn/authenticate/start`

### `StytchContracts2.Webauthn.Credentials`

- `get(userId:domain:)`: `GET /v1/webauthn/credentials/{userId}/{domain}`

### `StytchContracts2.Webauthn.Register`

- `create(_:)`: `POST /v1/webauthn/register`

### `StytchContracts2.Webauthn.Register.Start`

- `create(_:)`: `POST /v1/webauthn/register/start`

## Laws

- `Stytch.API.Laws.reads(_:)`

## Left out

- The check of a received webhook's signature: it is not part of the API that the description gives.

## Notice

`Tests/Fixtures/openapi.yml` is Stytch's, under the MIT licence in `Tests/Fixtures/LICENSE`. The AGPL and the commercial licence cover only what this package adds. The package is independent of Stytch.
