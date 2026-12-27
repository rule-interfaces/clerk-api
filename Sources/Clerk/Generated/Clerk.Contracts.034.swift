import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Instance {
    public struct ChangeDomain: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Instance {
    public var changeDomain: Clerk.Path.Instance.ChangeDomain { .init(contract: contract) }
}

extension Clerk.Path.Instance.ChangeDomain {
    public func create(homeUrl: String? = nil, isSecondary: Bool? = nil) async throws(Clerk.Failure) {
        try await self.contract.instance.changeDomain.create(ClerkContracts1.Instance.ChangeDomain.Request.Create(homeUrl: homeUrl, isSecondary: isSecondary))
    }
}
