public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.BetaFeatures {
    public struct InstanceSettings: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.BetaFeatures {
    public var instanceSettings: Clerk.Path.BetaFeatures.InstanceSettings { .init(contract: contract) }
}

extension Clerk.Path.BetaFeatures.InstanceSettings {
    public func update(
        restrictedToAllowlist: Bool? = nil,
        fromEmailAddress: String? = nil,
        progressiveSignUp: Bool? = nil,
        testMode: Bool? = nil
    ) async throws(Clerk.Failure) -> ClerkContracts1.BetaFeatures.InstanceSettings.Reply.Update {
        try await self.contract.betaFeatures.instanceSettings.update(
            ClerkContracts1.BetaFeatures.InstanceSettings.Request.Update(
                restrictedToAllowlist: restrictedToAllowlist,
                fromEmailAddress: fromEmailAddress,
                progressiveSignUp: progressiveSignUp,
                testMode: testMode
            )
        )
    }
}
