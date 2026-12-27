public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct Sessions: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var sessions: Clerk.Path.Sessions { .init(contract: contract) }
}

extension Clerk.Path.Sessions {
    public func list(
        clientId: String? = nil,
        userId: String? = nil,
        status: ClerkContracts1.Sessions.Request.ListQuery.Status? = nil,
        paginated: Bool? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Clerk.Failure) -> [Clerk.Session] {
        try await self.contract.sessions.list(ClerkContracts1.Sessions.Request.ListQuery(clientId: clientId, userId: userId, status: status, paginated: paginated, limit: limit, offset: offset))
    }

    public func create(userId: String, activeOrganizationId: String? = nil) async throws(Clerk.Failure) -> Clerk.Session {
        try await self.contract.sessions.create(ClerkContracts1.Sessions.Request.Create(userId: userId, activeOrganizationId: activeOrganizationId))
    }
}
