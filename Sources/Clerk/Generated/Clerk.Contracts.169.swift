public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct Directory: Sendable {
        package let contract: ClerkContracts.API
        package let directoryId: String
    }
}

extension Clerk.Path {
    public func directory(_ directoryId: String) -> Clerk.Path.Directory { .init(contract: contract, directoryId: directoryId) }
}

extension Clerk.Path.Directory {
    public func get() async throws(Clerk.Failure) -> Clerk.Directory { try await self.contract.directories.get(directoryId: self.directoryId) }

    public func update(
        name: String? = nil,
        enabled: Bool? = nil,
        paused: Bool? = nil,
        provider: String? = nil,
        attributeMapping: [String: String]? = nil,
        groupRoleMappingEnabled: Bool? = nil,
        customAttributes: [ClerkContracts2.Directories.Request.Update.CustomAttributes]? = nil
    ) async throws(Clerk.Failure) -> Clerk.Directory {
        try await self.contract.directories.update(
            directoryId: self.directoryId,
            ClerkContracts2.Directories.Request.Update(
                name: name,
                enabled: enabled,
                paused: paused,
                provider: provider,
                attributeMapping: attributeMapping,
                groupRoleMappingEnabled: groupRoleMappingEnabled,
                customAttributes: customAttributes
            )
        )
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.directories.delete(directoryId: self.directoryId) }

    public func rotateApiKey() async throws(Clerk.Failure) -> Clerk.Directory { try await self.contract.directories.rotateApiKey(directoryId: self.directoryId) }
}
