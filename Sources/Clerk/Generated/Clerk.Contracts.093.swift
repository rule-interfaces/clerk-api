import Clerk_Contracts_1
public import Clerk_Types
public import JSON

extension Clerk.Path.User {
    public struct Metadata: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var metadata: Clerk.Path.User.Metadata { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.Metadata {
    public func replace(publicMetadata: JSON? = nil, privateMetadata: JSON? = nil, unsafeMetadata: JSON? = nil) async throws(Clerk.Failure) -> Clerk.User {
        try await self.contract.users.metadata.replace(
            userId: self.userId,
            ClerkContracts1.Users.Metadata.Request.Replace(publicMetadata: publicMetadata, privateMetadata: privateMetadata, unsafeMetadata: unsafeMetadata)
        )
    }

    public func update(publicMetadata: JSON? = nil, privateMetadata: JSON? = nil, unsafeMetadata: JSON? = nil) async throws(Clerk.Failure) -> Clerk.User {
        try await self.contract.users.metadata.update(
            userId: self.userId,
            ClerkContracts1.Users.Metadata.Request.Update(publicMetadata: publicMetadata, privateMetadata: privateMetadata, unsafeMetadata: unsafeMetadata)
        )
    }
}
