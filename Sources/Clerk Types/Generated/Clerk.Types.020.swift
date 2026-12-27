public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invitation: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.Invitation.Object
        public var id: String
        public var emailAddress: Coder::Coder.Text<Email::Email.Address>
        public var publicMetadata: JSON
        public var status: Clerk.Invitation.Status
        public var createdAt: Int64
        public var updatedAt: Int64
        public var revoked: Bool?
        public var url: String?
        public var expiresAt: Int64?

        public init(
            id: String,
            emailAddress: Coder::Coder.Text<Email::Email.Address>,
            publicMetadata: JSON,
            status: Clerk.Invitation.Status,
            createdAt: Int64,
            updatedAt: Int64,
            revoked: Bool? = nil,
            url: String? = nil,
            expiresAt: Int64? = nil
        ) {
            self.id = id
            self.emailAddress = emailAddress
            self.publicMetadata = publicMetadata
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.revoked = revoked
            self.url = url
            self.expiresAt = expiresAt
            self.object = .invitation
        }

        private init(
            object: Clerk.Invitation.Object,
            id: String,
            emailAddress: Coder::Coder.Text<Email::Email.Address>,
            publicMetadata: JSON,
            status: Clerk.Invitation.Status,
            createdAt: Int64,
            updatedAt: Int64,
            revoked: Bool?,
            url: String?,
            expiresAt: Int64?
        ) {
            self.object = object
            self.id = id
            self.emailAddress = emailAddress
            self.publicMetadata = publicMetadata
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.revoked = revoked
            self.url = url
            self.expiresAt = expiresAt
        }
    }
}

extension Clerk.Invitation.Object {
    public var description: String { rawValue }
}

extension Clerk.Invitation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "accepted": .accepted
            case "revoked": .revoked
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .accepted: "accepted"
        case .revoked: "revoked"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Clerk.Invitation {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invitation
    }
}

extension Clerk.Invitation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case accepted
        case revoked
        case expired
        case other(String)
    }
}
