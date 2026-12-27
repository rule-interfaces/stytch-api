public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbeddableMagicLinkFactor: Hashable, Sendable, JSON.Coded {
        public var embeddedId: String

        public init(embeddedId: String) {
            self.embeddedId = embeddedId
        }
    }
}
