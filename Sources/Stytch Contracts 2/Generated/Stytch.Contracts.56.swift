public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2.MagicLinks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var send: StytchContracts2.MagicLinks.Email.Send { get }
            var loginOrCreate: StytchContracts2.MagicLinks.Email.LoginOrCreate { get }
            var invite: StytchContracts2.MagicLinks.Email.Invite { get }
            var revokeInvite: StytchContracts2.MagicLinks.Email.RevokeInvite { get }
        }
    }
}

extension StytchContracts2.MagicLinks.Email: HTTP.Interface {}
