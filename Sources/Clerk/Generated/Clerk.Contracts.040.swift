public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct Machines: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var machines: Clerk.Path.Machines { .init(contract: contract) }
}

extension Clerk.Path.Machines {
    public func list(limit: Int64? = nil, offset: Int64? = nil, query: String? = nil, orderBy: String? = nil) async throws(Clerk.Failure) -> ClerkContracts1.Machines.Reply.List {
        try await self.contract.machines.list(ClerkContracts1.Machines.Request.ListQuery(limit: limit, offset: offset, query: query, orderBy: orderBy))
    }

    public func create(name: String, scopedMachines: [String]? = nil, defaultTokenTtl: Int64? = nil) async throws(Clerk.Failure) -> ClerkContracts1.Machines.Reply.Create {
        try await self.contract.machines.create(ClerkContracts1.Machines.Request.Create(name: name, scopedMachines: scopedMachines, defaultTokenTtl: defaultTokenTtl))
    }
}
