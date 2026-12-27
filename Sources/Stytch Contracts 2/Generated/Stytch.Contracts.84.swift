public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var metrics: StytchContracts2.Projects.Metrics { get }
        }
    }
}

extension StytchContracts2.Projects: HTTP.Interface {}
