public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct ScimDirectory: Sendable {
        package let contract: ClerkContracts.API
        package let scimDirectoryId: String
    }
}

extension Clerk.Path {
    public func scimDirectory(_ scimDirectoryId: String) -> Clerk.Path.ScimDirectory { .init(contract: contract, scimDirectoryId: scimDirectoryId) }
}

extension Clerk.Path.ScimDirectory {
    public func get() async throws(Clerk.Failure) -> Clerk.SCIMDirectory { try await self.contract.scimDirectories.get(scimDirectoryId: self.scimDirectoryId) }

    public func update(
        name: String? = nil,
        enabled: Bool? = nil,
        paused: Bool? = nil,
        provider: String? = nil,
        attributeMapping: [String: String]? = nil,
        groupRoleMappingEnabled: Bool? = nil,
        customAttributes: [ClerkContracts2.ScimDirectories.Request.Update.CustomAttributes]? = nil
    ) async throws(Clerk.Failure) -> Clerk.SCIMDirectory {
        try await self.contract.scimDirectories.update(
            scimDirectoryId: self.scimDirectoryId,
            ClerkContracts2.ScimDirectories.Request.Update(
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

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.scimDirectories.delete(scimDirectoryId: self.scimDirectoryId) }

    public func rotateApiKey() async throws(Clerk.Failure) -> Clerk.SCIMDirectory { try await self.contract.scimDirectories.rotateApiKey(scimDirectoryId: self.scimDirectoryId) }
}
