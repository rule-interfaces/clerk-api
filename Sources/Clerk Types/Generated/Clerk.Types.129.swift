public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseConnectionTestRun: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Clerk.EnterpriseConnectionTestRun.Status
        public var connectionType: Clerk.EnterpriseConnectionTestRun.ConnectionType
        public var createdAt: Int64
        public var parsedUserInfo: Clerk.EnterpriseConnectionTestRun.ParsedUserInfo?
        public var logs: [Clerk.EnterpriseConnectionTestRun.Logs]?
        public var saml: Clerk.EnterpriseConnectionTestRun.Saml?
        public var oauth: Clerk.EnterpriseConnectionTestRun.Oauth?

        public init(
            id: String,
            status: Clerk.EnterpriseConnectionTestRun.Status,
            connectionType: Clerk.EnterpriseConnectionTestRun.ConnectionType,
            createdAt: Int64,
            parsedUserInfo: Clerk.EnterpriseConnectionTestRun.ParsedUserInfo? = nil,
            logs: [Clerk.EnterpriseConnectionTestRun.Logs]? = nil,
            saml: Clerk.EnterpriseConnectionTestRun.Saml? = nil,
            oauth: Clerk.EnterpriseConnectionTestRun.Oauth? = nil
        ) {
            self.id = id
            self.status = status
            self.connectionType = connectionType
            self.createdAt = createdAt
            self.parsedUserInfo = parsedUserInfo
            self.logs = logs
            self.saml = saml
            self.oauth = oauth
        }
    }
}

extension Clerk.EnterpriseConnectionTestRun.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "success": .success
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .success: "success"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Clerk.EnterpriseConnectionTestRun.ConnectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "saml": .saml
            case "oauth": .oauth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saml: "saml"
        case .oauth: "oauth"
        case .other(let value): value
        }
    }
}

extension Clerk.EnterpriseConnectionTestRun {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case other(String)
    }
}

extension Clerk.EnterpriseConnectionTestRun {
    public enum ConnectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saml
        case oauth
        case other(String)
    }
}

extension Clerk.EnterpriseConnectionTestRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParsedUserInfo: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var firstName: String?
        public var lastName: String?
        public var userId: String?

        public init(emailAddress: String? = nil, firstName: String? = nil, lastName: String? = nil, userId: String? = nil) {
            self.emailAddress = emailAddress
            self.firstName = firstName
            self.lastName = lastName
            self.userId = userId
        }
    }
}

extension Clerk.EnterpriseConnectionTestRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logs: Hashable, Sendable, JSON.Coded {
        public var level: String
        public var message: String
        public var code: String?
        public var shortMessage: String?

        public init(level: String, message: String, code: String? = nil, shortMessage: String? = nil) {
            self.level = level
            self.message = message
            self.code = code
            self.shortMessage = shortMessage
        }
    }
}

extension Clerk.EnterpriseConnectionTestRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Saml: Hashable, Sendable, JSON.Coded {
        public var samlRequest: String?
        public var samlResponse: String?
        public var relayState: String?

        public init(samlRequest: String? = nil, samlResponse: String? = nil, relayState: String? = nil) {
            self.samlRequest = samlRequest
            self.samlResponse = samlResponse
            self.relayState = relayState
        }
    }
}

extension Clerk.EnterpriseConnectionTestRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Oauth: Hashable, Sendable, JSON.Coded {
        public var idToken: String?
        public var accessToken: String?
        public var userInfo: String?

        public init(idToken: String? = nil, accessToken: String? = nil, userInfo: String? = nil) {
            self.idToken = idToken
            self.accessToken = accessToken
            self.userInfo = userInfo
        }
    }
}
