import Clerk_Contracts_1
public import Clerk_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Clerk.Path.User {
    public struct ProfileImage: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var profileImage: Clerk.Path.User.ProfileImage { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.ProfileImage {
    public func create(file: HTTP.Body.Multipart.File? = nil) async throws(Clerk.Failure) -> Clerk.User {
        try await self.contract.users.profileImage.create(userId: self.userId, ClerkContracts1.Users.ProfileImage.Request.Create(file: file))
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.User { try await self.contract.users.profileImage.delete(userId: self.userId) }
}
