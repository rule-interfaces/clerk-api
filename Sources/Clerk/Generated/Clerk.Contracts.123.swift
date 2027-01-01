import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct TemplateType: Sendable {
        package let contract: ClerkContracts.API
        package let templateType: String
    }
}

extension Clerk.Path {
    public func templateType(_ templateType: String) -> Clerk.Path.TemplateType { .init(contract: contract, templateType: templateType) }
}

extension Clerk.Path.TemplateType {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> [Clerk.Template] {
        try await self.contract.templates.list(templateType: self.templateType, ClerkContracts1.Templates.Request.ListQuery(paginated: paginated, limit: limit, offset: offset))
    }
}
