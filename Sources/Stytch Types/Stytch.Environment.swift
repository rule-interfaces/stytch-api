extension Stytch {
    @frozen public enum Environment: Hashable, Sendable, CaseIterable {
        case live
        case test
    }
}

extension Stytch.Environment {
    public init(of project: Stytch.Project) {
        self = project.description.hasPrefix("project-live-") ? .live : .test
    }
}
