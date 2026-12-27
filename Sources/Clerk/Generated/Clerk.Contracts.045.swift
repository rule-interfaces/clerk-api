import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct RedirectUrls: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var redirectUrls: Clerk.Path.RedirectUrls { .init(contract: contract) }
}

extension Clerk.Path.RedirectUrls {
    public func list(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> [Clerk.RedirectURL] {
        try await self.contract.redirectUrls.list(ClerkContracts2.RedirectUrls.Request.ListQuery(paginated: paginated, limit: limit, offset: offset))
    }

    public func create(url: String) async throws(Clerk.Failure) -> Clerk.RedirectURL { try await self.contract.redirectUrls.create(ClerkContracts2.RedirectUrls.Request.Create(url: url)) }
}
