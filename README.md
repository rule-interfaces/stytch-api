# stytch-api

An unofficial interface for the Stytch API. Not affiliated with or endorsed by Stytch.

An unofficial interface for the Stytch API.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/stytch-api", branch: "main")`
- `.product(name: "Stytch", package: "stytch-api")`
- `.product(name: "Stytch HTTP Client", package: "stytch-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Stytch Test Support", package: "stytch-api")`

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
