public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CryptoWallets: CryptoWallets.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts2.CryptoWallets.Authenticate { get }
        }
    }
}

extension StytchContracts2.CryptoWallets: HTTP.Interface {}
