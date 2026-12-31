public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationFactor: Hashable, Sendable, JSON.Coded {
        public var type: Stytch.AuthenticationFactor.TypeValue
        public var deliveryMethod: Stytch.AuthenticationFactor.DeliveryMethod
        public var lastAuthenticatedAt: String?
        public var createdAt: String?
        public var updatedAt: String?
        public var emailFactor: Stytch.EmailFactor?
        public var phoneNumberFactor: Stytch.PhoneNumberFactor?
        public var googleOauthFactor: Stytch.GoogleOAuthFactor?
        public var microsoftOauthFactor: Stytch.MicrosoftOAuthFactor?
        public var appleOauthFactor: Stytch.AppleOAuthFactor?
        public var webauthnFactor: Stytch.WebAuthnFactor?
        public var authenticatorAppFactor: Stytch.AuthenticatorAppFactor?
        public var githubOauthFactor: Stytch.GithubOAuthFactor?
        public var recoveryCodeFactor: Stytch.RecoveryCodeFactor?
        public var facebookOauthFactor: Stytch.FacebookOAuthFactor?
        public var cryptoWalletFactor: Stytch.CryptoWalletFactor?
        public var amazonOauthFactor: Stytch.AmazonOAuthFactor?
        public var bitbucketOauthFactor: Stytch.BitbucketOAuthFactor?
        public var coinbaseOauthFactor: Stytch.CoinbaseOAuthFactor?
        public var discordOauthFactor: Stytch.DiscordOAuthFactor?
        public var figmaOauthFactor: Stytch.FigmaOAuthFactor?
        public var gitLabOauthFactor: Stytch.GitLabOAuthFactor?
        public var instagramOauthFactor: Stytch.InstagramOAuthFactor?
        public var linkedInOauthFactor: Stytch.LinkedInOAuthFactor?
        public var shopifyOauthFactor: Stytch.ShopifyOAuthFactor?
        public var slackOauthFactor: Stytch.SlackOAuthFactor?
        public var snapchatOauthFactor: Stytch.SnapchatOAuthFactor?
        public var spotifyOauthFactor: Stytch.SpotifyOAuthFactor?
        public var steamOauthFactor: Stytch.SteamOAuthFactor?
        public var tikTokOauthFactor: Stytch.TikTokOAuthFactor?
        public var twitchOauthFactor: Stytch.TwitchOAuthFactor?
        public var twitterOauthFactor: Stytch.TwitterOAuthFactor?
        public var embeddableMagicLinkFactor: Stytch.EmbeddableMagicLinkFactor?
        public var biometricFactor: Stytch.BiometricFactor?
        public var samlSsoFactor: Stytch.SAMLSSOFactor?
        public var oidcSsoFactor: Stytch.OIDCSSOFactor?
        public var salesforceOauthFactor: Stytch.SalesforceOAuthFactor?
        public var yahooOauthFactor: Stytch.YahooOAuthFactor?
        public var hubspotOauthFactor: Stytch.HubspotOAuthFactor?
        public var slackOauthExchangeFactor: Stytch.SlackOAuthExchangeFactor?
        public var hubspotOauthExchangeFactor: Stytch.HubspotOAuthExchangeFactor?
        public var githubOauthExchangeFactor: Stytch.GithubOAuthExchangeFactor?
        public var googleOauthExchangeFactor: Stytch.GoogleOAuthExchangeFactor?
        public var impersonatedFactor: Stytch.ImpersonatedFactor?
        public var oauthAccessTokenExchangeFactor: Stytch.OAuthAccessTokenExchangeFactor?
        public var trustedAuthTokenFactor: Stytch.TrustedAuthTokenFactor?

        @inline(never)
        public init(
            type: Stytch.AuthenticationFactor.TypeValue,
            deliveryMethod: Stytch.AuthenticationFactor.DeliveryMethod,
            lastAuthenticatedAt: String? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            emailFactor: Stytch.EmailFactor? = nil,
            phoneNumberFactor: Stytch.PhoneNumberFactor? = nil,
            googleOauthFactor: Stytch.GoogleOAuthFactor? = nil,
            microsoftOauthFactor: Stytch.MicrosoftOAuthFactor? = nil,
            appleOauthFactor: Stytch.AppleOAuthFactor? = nil,
            webauthnFactor: Stytch.WebAuthnFactor? = nil,
            authenticatorAppFactor: Stytch.AuthenticatorAppFactor? = nil,
            githubOauthFactor: Stytch.GithubOAuthFactor? = nil,
            recoveryCodeFactor: Stytch.RecoveryCodeFactor? = nil,
            facebookOauthFactor: Stytch.FacebookOAuthFactor? = nil,
            cryptoWalletFactor: Stytch.CryptoWalletFactor? = nil,
            amazonOauthFactor: Stytch.AmazonOAuthFactor? = nil,
            bitbucketOauthFactor: Stytch.BitbucketOAuthFactor? = nil,
            coinbaseOauthFactor: Stytch.CoinbaseOAuthFactor? = nil,
            discordOauthFactor: Stytch.DiscordOAuthFactor? = nil,
            figmaOauthFactor: Stytch.FigmaOAuthFactor? = nil,
            gitLabOauthFactor: Stytch.GitLabOAuthFactor? = nil,
            instagramOauthFactor: Stytch.InstagramOAuthFactor? = nil,
            linkedInOauthFactor: Stytch.LinkedInOAuthFactor? = nil,
            shopifyOauthFactor: Stytch.ShopifyOAuthFactor? = nil,
            slackOauthFactor: Stytch.SlackOAuthFactor? = nil,
            snapchatOauthFactor: Stytch.SnapchatOAuthFactor? = nil,
            spotifyOauthFactor: Stytch.SpotifyOAuthFactor? = nil,
            steamOauthFactor: Stytch.SteamOAuthFactor? = nil,
            tikTokOauthFactor: Stytch.TikTokOAuthFactor? = nil,
            twitchOauthFactor: Stytch.TwitchOAuthFactor? = nil,
            twitterOauthFactor: Stytch.TwitterOAuthFactor? = nil,
            embeddableMagicLinkFactor: Stytch.EmbeddableMagicLinkFactor? = nil,
            biometricFactor: Stytch.BiometricFactor? = nil,
            samlSsoFactor: Stytch.SAMLSSOFactor? = nil,
            oidcSsoFactor: Stytch.OIDCSSOFactor? = nil,
            salesforceOauthFactor: Stytch.SalesforceOAuthFactor? = nil,
            yahooOauthFactor: Stytch.YahooOAuthFactor? = nil,
            hubspotOauthFactor: Stytch.HubspotOAuthFactor? = nil,
            slackOauthExchangeFactor: Stytch.SlackOAuthExchangeFactor? = nil,
            hubspotOauthExchangeFactor: Stytch.HubspotOAuthExchangeFactor? = nil,
            githubOauthExchangeFactor: Stytch.GithubOAuthExchangeFactor? = nil,
            googleOauthExchangeFactor: Stytch.GoogleOAuthExchangeFactor? = nil,
            impersonatedFactor: Stytch.ImpersonatedFactor? = nil,
            oauthAccessTokenExchangeFactor: Stytch.OAuthAccessTokenExchangeFactor? = nil,
            trustedAuthTokenFactor: Stytch.TrustedAuthTokenFactor? = nil
        ) {
            self.type = type
            self.deliveryMethod = deliveryMethod
            self.lastAuthenticatedAt = lastAuthenticatedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.emailFactor = emailFactor
            self.phoneNumberFactor = phoneNumberFactor
            self.googleOauthFactor = googleOauthFactor
            self.microsoftOauthFactor = microsoftOauthFactor
            self.appleOauthFactor = appleOauthFactor
            self.webauthnFactor = webauthnFactor
            self.authenticatorAppFactor = authenticatorAppFactor
            self.githubOauthFactor = githubOauthFactor
            self.recoveryCodeFactor = recoveryCodeFactor
            self.facebookOauthFactor = facebookOauthFactor
            self.cryptoWalletFactor = cryptoWalletFactor
            self.amazonOauthFactor = amazonOauthFactor
            self.bitbucketOauthFactor = bitbucketOauthFactor
            self.coinbaseOauthFactor = coinbaseOauthFactor
            self.discordOauthFactor = discordOauthFactor
            self.figmaOauthFactor = figmaOauthFactor
            self.gitLabOauthFactor = gitLabOauthFactor
            self.instagramOauthFactor = instagramOauthFactor
            self.linkedInOauthFactor = linkedInOauthFactor
            self.shopifyOauthFactor = shopifyOauthFactor
            self.slackOauthFactor = slackOauthFactor
            self.snapchatOauthFactor = snapchatOauthFactor
            self.spotifyOauthFactor = spotifyOauthFactor
            self.steamOauthFactor = steamOauthFactor
            self.tikTokOauthFactor = tikTokOauthFactor
            self.twitchOauthFactor = twitchOauthFactor
            self.twitterOauthFactor = twitterOauthFactor
            self.embeddableMagicLinkFactor = embeddableMagicLinkFactor
            self.biometricFactor = biometricFactor
            self.samlSsoFactor = samlSsoFactor
            self.oidcSsoFactor = oidcSsoFactor
            self.salesforceOauthFactor = salesforceOauthFactor
            self.yahooOauthFactor = yahooOauthFactor
            self.hubspotOauthFactor = hubspotOauthFactor
            self.slackOauthExchangeFactor = slackOauthExchangeFactor
            self.hubspotOauthExchangeFactor = hubspotOauthExchangeFactor
            self.githubOauthExchangeFactor = githubOauthExchangeFactor
            self.googleOauthExchangeFactor = googleOauthExchangeFactor
            self.impersonatedFactor = impersonatedFactor
            self.oauthAccessTokenExchangeFactor = oauthAccessTokenExchangeFactor
            self.trustedAuthTokenFactor = trustedAuthTokenFactor
        }
    }
}

extension Stytch.AuthenticationFactor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "magic_link": .magicLink
            case "otp": .otp
            case "oauth": .oauth
            case "webauthn": .webauthn
            case "totp": .totp
            case "crypto": .crypto
            case "password": .password
            case "signature_challenge": .signatureChallenge
            case "sso": .sso
            case "imported": .imported
            case "recovery_codes": .recoveryCodes
            case "email_otp": .emailOtp
            case "impersonated": .impersonated
            case "trusted_auth_token": .trustedAuthToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .magicLink: "magic_link"
        case .otp: "otp"
        case .oauth: "oauth"
        case .webauthn: "webauthn"
        case .totp: "totp"
        case .crypto: "crypto"
        case .password: "password"
        case .signatureChallenge: "signature_challenge"
        case .sso: "sso"
        case .imported: "imported"
        case .recoveryCodes: "recovery_codes"
        case .emailOtp: "email_otp"
        case .impersonated: "impersonated"
        case .trustedAuthToken: "trusted_auth_token"
        case .other(let value): value
        }
    }
}

extension Stytch.AuthenticationFactor.DeliveryMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "sms": .sms
            case "whatsapp": .whatsapp
            case "embedded": .embedded
            case "oauth_google": .oauthGoogle
            case "oauth_microsoft": .oauthMicrosoft
            case "oauth_apple": .oauthApple
            case "webauthn_registration": .webauthnRegistration
            case "authenticator_app": .authenticatorApp
            case "oauth_github": .oauthGithub
            case "recovery_code": .recoveryCode
            case "oauth_facebook": .oauthFacebook
            case "crypto_wallet": .cryptoWallet
            case "oauth_amazon": .oauthAmazon
            case "oauth_bitbucket": .oauthBitbucket
            case "oauth_coinbase": .oauthCoinbase
            case "oauth_discord": .oauthDiscord
            case "oauth_figma": .oauthFigma
            case "oauth_gitlab": .oauthGitlab
            case "oauth_instagram": .oauthInstagram
            case "oauth_linkedin": .oauthLinkedin
            case "oauth_shopify": .oauthShopify
            case "oauth_slack": .oauthSlack
            case "oauth_snapchat": .oauthSnapchat
            case "oauth_spotify": .oauthSpotify
            case "oauth_steam": .oauthSteam
            case "oauth_tiktok": .oauthTiktok
            case "oauth_twitch": .oauthTwitch
            case "oauth_twitter": .oauthTwitter
            case "knowledge": .knowledge
            case "biometric": .biometric
            case "sso_saml": .ssoSaml
            case "sso_oidc": .ssoOidc
            case "oauth_salesforce": .oauthSalesforce
            case "oauth_yahoo": .oauthYahoo
            case "oauth_hubspot": .oauthHubspot
            case "imported_auth0": .importedAuth0
            case "oauth_exchange_slack": .oauthExchangeSlack
            case "oauth_exchange_hubspot": .oauthExchangeHubspot
            case "oauth_exchange_github": .oauthExchangeGithub
            case "oauth_exchange_google": .oauthExchangeGoogle
            case "impersonation": .impersonation
            case "oauth_access_token_exchange": .oauthAccessTokenExchange
            case "trusted_token_exchange": .trustedTokenExchange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .sms: "sms"
        case .whatsapp: "whatsapp"
        case .embedded: "embedded"
        case .oauthGoogle: "oauth_google"
        case .oauthMicrosoft: "oauth_microsoft"
        case .oauthApple: "oauth_apple"
        case .webauthnRegistration: "webauthn_registration"
        case .authenticatorApp: "authenticator_app"
        case .oauthGithub: "oauth_github"
        case .recoveryCode: "recovery_code"
        case .oauthFacebook: "oauth_facebook"
        case .cryptoWallet: "crypto_wallet"
        case .oauthAmazon: "oauth_amazon"
        case .oauthBitbucket: "oauth_bitbucket"
        case .oauthCoinbase: "oauth_coinbase"
        case .oauthDiscord: "oauth_discord"
        case .oauthFigma: "oauth_figma"
        case .oauthGitlab: "oauth_gitlab"
        case .oauthInstagram: "oauth_instagram"
        case .oauthLinkedin: "oauth_linkedin"
        case .oauthShopify: "oauth_shopify"
        case .oauthSlack: "oauth_slack"
        case .oauthSnapchat: "oauth_snapchat"
        case .oauthSpotify: "oauth_spotify"
        case .oauthSteam: "oauth_steam"
        case .oauthTiktok: "oauth_tiktok"
        case .oauthTwitch: "oauth_twitch"
        case .oauthTwitter: "oauth_twitter"
        case .knowledge: "knowledge"
        case .biometric: "biometric"
        case .ssoSaml: "sso_saml"
        case .ssoOidc: "sso_oidc"
        case .oauthSalesforce: "oauth_salesforce"
        case .oauthYahoo: "oauth_yahoo"
        case .oauthHubspot: "oauth_hubspot"
        case .importedAuth0: "imported_auth0"
        case .oauthExchangeSlack: "oauth_exchange_slack"
        case .oauthExchangeHubspot: "oauth_exchange_hubspot"
        case .oauthExchangeGithub: "oauth_exchange_github"
        case .oauthExchangeGoogle: "oauth_exchange_google"
        case .impersonation: "impersonation"
        case .oauthAccessTokenExchange: "oauth_access_token_exchange"
        case .trustedTokenExchange: "trusted_token_exchange"
        case .other(let value): value
        }
    }
}

extension Stytch.AuthenticationFactor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case magicLink
        case otp
        case oauth
        case webauthn
        case totp
        case crypto
        case password
        case signatureChallenge
        case sso
        case imported
        case recoveryCodes
        case emailOtp
        case impersonated
        case trustedAuthToken
        case other(String)
    }
}

extension Stytch.AuthenticationFactor {
    public enum DeliveryMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case sms
        case whatsapp
        case embedded
        case oauthGoogle
        case oauthMicrosoft
        case oauthApple
        case webauthnRegistration
        case authenticatorApp
        case oauthGithub
        case recoveryCode
        case oauthFacebook
        case cryptoWallet
        case oauthAmazon
        case oauthBitbucket
        case oauthCoinbase
        case oauthDiscord
        case oauthFigma
        case oauthGitlab
        case oauthInstagram
        case oauthLinkedin
        case oauthShopify
        case oauthSlack
        case oauthSnapchat
        case oauthSpotify
        case oauthSteam
        case oauthTiktok
        case oauthTwitch
        case oauthTwitter
        case knowledge
        case biometric
        case ssoSaml
        case ssoOidc
        case oauthSalesforce
        case oauthYahoo
        case oauthHubspot
        case importedAuth0
        case oauthExchangeSlack
        case oauthExchangeHubspot
        case oauthExchangeGithub
        case oauthExchangeGoogle
        case impersonation
        case oauthAccessTokenExchange
        case trustedTokenExchange
        case other(String)
    }
}
