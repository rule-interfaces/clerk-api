public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DNSTarget: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var value: String
        public var recordType: Clerk.DNSTarget.RecordType
        public var required: Bool
        public var automationDisposition: Clerk.DNSTarget.AutomationDisposition?

        public init(host: String, value: String, recordType: Clerk.DNSTarget.RecordType, required: Bool, automationDisposition: Clerk.DNSTarget.AutomationDisposition? = nil) {
            self.host = host
            self.value = value
            self.recordType = recordType
            self.required = required
            self.automationDisposition = automationDisposition
        }
    }
}

extension Clerk.DNSTarget.RecordType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CNAME": .cname
            case "TXT": .txt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cname: "CNAME"
        case .txt: "TXT"
        case .other(let value): value
        }
    }
}

extension Clerk.DNSTarget.AutomationDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "already_satisfied": .alreadySatisfied
            case "safe_to_create": .safeToCreate
            case "manual_resolution_required": .manualResolutionRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alreadySatisfied: "already_satisfied"
        case .safeToCreate: "safe_to_create"
        case .manualResolutionRequired: "manual_resolution_required"
        case .other(let value): value
        }
    }
}

extension Clerk.DNSTarget {
    public enum RecordType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cname
        case txt
        case other(String)
    }
}

extension Clerk.DNSTarget {
    public enum AutomationDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alreadySatisfied
        case safeToCreate
        case manualResolutionRequired
        case other(String)
    }
}
