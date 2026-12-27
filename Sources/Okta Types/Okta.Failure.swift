public import IETF_RFC_9110
public import Okta_Types_1

extension Okta {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: Swift.String?, reason: Swift.String?)
        case unreachable
        case unreadable
    }
}
