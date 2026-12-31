public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoveredOrganization: Hashable, Sendable, JSON.Coded {
        public var memberAuthenticated: Bool
        public var organization: Stytch.Organization?
        public var membership: Stytch.Membership?
        public var primaryRequired: Stytch.PrimaryRequired?
        public var mfaRequired: Stytch.MfaRequired?

        @inline(never)
        public init(
            memberAuthenticated: Bool,
            organization: Stytch.Organization? = nil,
            membership: Stytch.Membership? = nil,
            primaryRequired: Stytch.PrimaryRequired? = nil,
            mfaRequired: Stytch.MfaRequired? = nil
        ) {
            self.memberAuthenticated = memberAuthenticated
            self.organization = organization
            self.membership = membership
            self.primaryRequired = primaryRequired
            self.mfaRequired = mfaRequired
        }
    }
}
