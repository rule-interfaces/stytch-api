public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fingerprint: Fingerprint.Interface, Sendable {
        public protocol Interface {
            var lookup: StytchContracts2.Fingerprint.Lookup { get }
        }
    }
}

extension StytchContracts2.Fingerprint: HTTP.Interface {}
