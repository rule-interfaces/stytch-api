public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLConnection: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var connectionId: String
        public var status: String
        public var idpEntityId: String
        public var displayName: String
        public var idpSsoUrl: String
        public var acsUrl: String
        public var audienceUri: String
        public var signingCertificates: [Stytch.X509Certificate]
        public var verificationCertificates: [Stytch.X509Certificate]
        public var encryptionPrivateKeys: [Stytch.EncryptionPrivateKey]
        public var samlConnectionImplicitRoleAssignments: [Stytch.SAMLConnectionImplicitRoleAssignment]
        public var samlGroupImplicitRoleAssignments: [Stytch.SAMLGroupImplicitRoleAssignment]
        public var alternativeAudienceUri: String
        public var identityProvider: String
        public var nameidFormat: String
        public var alternativeAcsUrl: String
        public var idpInitiatedAuthDisabled: Bool
        public var allowGatewayCallback: Bool
        public var attributeMapping: JSON?

        public init(
            organizationId: String,
            connectionId: String,
            status: String,
            idpEntityId: String,
            displayName: String,
            idpSsoUrl: String,
            acsUrl: String,
            audienceUri: String,
            signingCertificates: [Stytch.X509Certificate],
            verificationCertificates: [Stytch.X509Certificate],
            encryptionPrivateKeys: [Stytch.EncryptionPrivateKey],
            samlConnectionImplicitRoleAssignments: [Stytch.SAMLConnectionImplicitRoleAssignment],
            samlGroupImplicitRoleAssignments: [Stytch.SAMLGroupImplicitRoleAssignment],
            alternativeAudienceUri: String,
            identityProvider: String,
            nameidFormat: String,
            alternativeAcsUrl: String,
            idpInitiatedAuthDisabled: Bool,
            allowGatewayCallback: Bool,
            attributeMapping: JSON? = nil
        ) {
            self.organizationId = organizationId
            self.connectionId = connectionId
            self.status = status
            self.idpEntityId = idpEntityId
            self.displayName = displayName
            self.idpSsoUrl = idpSsoUrl
            self.acsUrl = acsUrl
            self.audienceUri = audienceUri
            self.signingCertificates = signingCertificates
            self.verificationCertificates = verificationCertificates
            self.encryptionPrivateKeys = encryptionPrivateKeys
            self.samlConnectionImplicitRoleAssignments = samlConnectionImplicitRoleAssignments
            self.samlGroupImplicitRoleAssignments = samlGroupImplicitRoleAssignments
            self.alternativeAudienceUri = alternativeAudienceUri
            self.identityProvider = identityProvider
            self.nameidFormat = nameidFormat
            self.alternativeAcsUrl = alternativeAcsUrl
            self.idpInitiatedAuthDisabled = idpInitiatedAuthDisabled
            self.allowGatewayCallback = allowGatewayCallback
            self.attributeMapping = attributeMapping
        }
    }
}
