import Clerk_Contracts_1
public import Clerk_Types
public import JSON

extension Clerk.Path.Templates {
    public struct Item: Sendable {
        package let contract: ClerkContracts.API
        package let templateType: String
        package let slug: String
    }
}

extension Clerk.Path.Templates {
    public func callAsFunction(_ templateType: String, _ slug: String) -> Clerk.Path.Templates.Item { .init(contract: contract, templateType: templateType, slug: slug) }
}

extension Clerk.Path.Templates.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Clerk.Failure) -> Clerk.Template { try await self.contract.templates.get(templateType: self.templateType, slug: self.slug) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func upsert(
        name: String? = nil,
        subject: String? = nil,
        markup: String? = nil,
        body: String? = nil,
        deliveredByClerk: Bool? = nil,
        fromEmailName: String? = nil,
        replyToEmailName: String? = nil
    ) async throws(Clerk.Failure) -> Clerk.Template {
        try await self.contract.templates.upsert(
            templateType: self.templateType,
            slug: self.slug,
            ClerkContracts1.Templates.Request.Upsert(
                name: name,
                subject: subject,
                markup: markup,
                body: body,
                deliveredByClerk: deliveredByClerk,
                fromEmailName: fromEmailName,
                replyToEmailName: replyToEmailName
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func revert() async throws(Clerk.Failure) -> Clerk.Template { try await self.contract.templates.revert(templateType: self.templateType, slug: self.slug) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func preview(subject: String? = nil, body: String? = nil, fromEmailName: String? = nil, replyToEmailName: String? = nil) async throws(Clerk.Failure) -> JSON {
        try await self.contract.templates.preview(
            templateType: self.templateType,
            slug: self.slug,
            ClerkContracts1.Templates.Request.Preview(subject: subject, body: body, fromEmailName: fromEmailName, replyToEmailName: replyToEmailName)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func toggleDelivery(deliveredByClerk: Bool? = nil) async throws(Clerk.Failure) -> Clerk.Template {
        try await self.contract.templates.toggleDelivery(templateType: self.templateType, slug: self.slug, ClerkContracts1.Templates.Request.ToggleDelivery(deliveredByClerk: deliveredByClerk))
    }
}
