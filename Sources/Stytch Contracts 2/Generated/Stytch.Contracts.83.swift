public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Stytch.Failure) -> Stytch.ProjectMetricsResponse
        }
    }
}

extension StytchContracts2.Projects.Metrics: HTTP.Interface {}

extension StytchContracts2.Projects.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects/metrics"
    }
}
