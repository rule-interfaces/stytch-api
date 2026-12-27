import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Stytch.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Stytch.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Stytch.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Stytch.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Stytch.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Stytch.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.errorType, reason: explanation?.errorMessage)
    }

    public func serialize(_ output: Stytch.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Stytch.Failure.Explanation.coder.serialize(Stytch.Failure.Explanation(errorType: code, errorMessage: reason), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Stytch.Failure.Refusal: Swift.Equatable {}
extension Stytch.Failure.Refusal: Swift.Hashable {}
