public import Stytch_Types

extension Stytch.Path.B2b.Oauth {
    public struct Discovery: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Oauth {
    public var discovery: Stytch.Path.B2b.Oauth.Discovery { .init(contract: contract) }
}
