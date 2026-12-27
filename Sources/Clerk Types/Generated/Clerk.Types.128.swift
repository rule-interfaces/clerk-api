public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLConnectionLoginHint: Hashable, Sendable, JSON.Coded {
        public var mode: Clerk.SAMLConnectionLoginHint.Mode
        public var source: String?

        public init(mode: Clerk.SAMLConnectionLoginHint.Mode, source: String? = nil) {
            self.mode = mode
            self.source = source
        }
    }
}

extension Clerk.SAMLConnectionLoginHint.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email_address": .emailAddress
            case "custom_attribute": .customAttribute
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailAddress: "email_address"
        case .customAttribute: "custom_attribute"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Clerk.SAMLConnectionLoginHint {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailAddress
        case customAttribute
        case off
        case other(String)
    }
}
