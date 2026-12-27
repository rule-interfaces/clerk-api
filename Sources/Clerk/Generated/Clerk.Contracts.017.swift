public import Clerk_Contracts_1
public import Clerk_Types
public import JSON

extension Clerk.Path {
    public struct Invitations: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var invitations: Clerk.Path.Invitations { .init(contract: contract) }
}

extension Clerk.Path.Invitations {
    public func list(
        status: ClerkContracts1.Invitations.Request.ListQuery.Status? = nil,
        query: String? = nil,
        emailAddress: [String]? = nil,
        orderBy: String? = nil,
        paginated: Bool? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Clerk.Failure) -> [Clerk.Invitation] {
        try await self.contract.invitations.list(
            ClerkContracts1.Invitations.Request.ListQuery(status: status, query: query, emailAddress: emailAddress, orderBy: orderBy, paginated: paginated, limit: limit, offset: offset)
        )
    }

    public func create(
        emailAddress: String,
        publicMetadata: JSON? = nil,
        redirectUrl: String? = nil,
        notify: Bool? = nil,
        ignoreExisting: Bool? = nil,
        expiresInDays: Int64? = nil,
        templateSlug: ClerkContracts1.Invitations.Request.Create.TemplateSlug? = nil
    ) async throws(Clerk.Failure) -> Clerk.Invitation {
        try await self.contract.invitations.create(
            ClerkContracts1.Invitations.Request.Create(
                emailAddress: emailAddress,
                publicMetadata: publicMetadata,
                redirectUrl: redirectUrl,
                notify: notify,
                ignoreExisting: ignoreExisting,
                expiresInDays: expiresInDays,
                templateSlug: templateSlug
            )
        )
    }
}
