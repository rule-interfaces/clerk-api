public import Clerk_Types

extension Clerk {
    public struct Path: Sendable {
        package let contract: ClerkContracts.API

        public init(_ api: ClerkContracts.API) { contract = api }
    }
}
