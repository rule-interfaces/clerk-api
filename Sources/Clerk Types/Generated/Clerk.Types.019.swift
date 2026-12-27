public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Template: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var object: String?
        public var instanceId: String?
        public var resourceType: String?
        public var templateType: String?
        public var name: String?
        public var slug: String?
        public var position: Int64?
        public var canRevert: Bool?
        public var canDelete: Bool?
        public var canEditBody: Bool?
        public var canToggle: Bool?
        public var subject: String?
        public var markup: String?
        public var body: String?
        public var availableVariables: [String]?
        public var requiredVariables: [String]?
        public var fromEmailName: String?
        public var replyToEmailName: String?
        public var deliveredByClerk: Bool?
        public var enabled: Bool?
        public var flaggedAsSuspicious: Bool?
        public var updatedAt: Int64?
        public var createdAt: Int64?

        public init(
            id: String? = nil,
            object: String? = nil,
            instanceId: String? = nil,
            resourceType: String? = nil,
            templateType: String? = nil,
            name: String? = nil,
            slug: String? = nil,
            position: Int64? = nil,
            canRevert: Bool? = nil,
            canDelete: Bool? = nil,
            canEditBody: Bool? = nil,
            canToggle: Bool? = nil,
            subject: String? = nil,
            markup: String? = nil,
            body: String? = nil,
            availableVariables: [String]? = nil,
            requiredVariables: [String]? = nil,
            fromEmailName: String? = nil,
            replyToEmailName: String? = nil,
            deliveredByClerk: Bool? = nil,
            enabled: Bool? = nil,
            flaggedAsSuspicious: Bool? = nil,
            updatedAt: Int64? = nil,
            createdAt: Int64? = nil
        ) {
            self.id = id
            self.object = object
            self.instanceId = instanceId
            self.resourceType = resourceType
            self.templateType = templateType
            self.name = name
            self.slug = slug
            self.position = position
            self.canRevert = canRevert
            self.canDelete = canDelete
            self.canEditBody = canEditBody
            self.canToggle = canToggle
            self.subject = subject
            self.markup = markup
            self.body = body
            self.availableVariables = availableVariables
            self.requiredVariables = requiredVariables
            self.fromEmailName = fromEmailName
            self.replyToEmailName = replyToEmailName
            self.deliveredByClerk = deliveredByClerk
            self.enabled = enabled
            self.flaggedAsSuspicious = flaggedAsSuspicious
            self.updatedAt = updatedAt
            self.createdAt = createdAt
        }
    }
}
