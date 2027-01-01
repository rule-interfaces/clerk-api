import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.BetaFeatures {
    public struct Domain: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.BetaFeatures {
    public var domain: Clerk.Path.BetaFeatures.Domain { .init(contract: contract) }
}

extension Clerk.Path.BetaFeatures.Domain {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(homeUrl: String? = nil, isSecondary: Bool? = nil) async throws(Clerk.Failure) {
        try await self.contract.betaFeatures.domain.update(ClerkContracts1.BetaFeatures.Domain.Request.Update(homeUrl: homeUrl, isSecondary: isSecondary))
    }
}
