public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct Logs: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var logs: Clerk.Path.Logs { .init(contract: contract) }
}

extension Clerk.Path.Logs {
    public func list(
        limit: Int64? = nil,
        startingAfter: String? = nil,
        endingBefore: String? = nil,
        subject: String? = nil,
        actor: String? = nil,
        userId: String? = nil,
        identifier: String? = nil,
        traceId: String? = nil,
        type: String? = nil,
        clientId: String? = nil,
        sessionId: String? = nil,
        impersonatorUserId: String? = nil,
        ipAddress: String? = nil,
        payloadFilter: [String: String]? = nil,
        payloadFields: String? = nil,
        filterMatch: ClerkContracts2.Logs.Request.ListQuery.FilterMatch? = nil,
        eventTimeAfter: Int64? = nil,
        eventTimeBefore: Int64? = nil,
        endUserFacingOnly: Bool? = nil,
        view: ClerkContracts2.Logs.Request.ListQuery.View? = nil,
        groupType: [String]? = nil,
        status: [String]? = nil
    ) async throws(Clerk.Failure) -> ClerkContracts2.Logs.Reply.List {
        try await self.contract.logs.list(
            ClerkContracts2.Logs.Request.ListQuery(
                limit: limit,
                startingAfter: startingAfter,
                endingBefore: endingBefore,
                subject: subject,
                actor: actor,
                userId: userId,
                identifier: identifier,
                traceId: traceId,
                type: type,
                clientId: clientId,
                sessionId: sessionId,
                impersonatorUserId: impersonatorUserId,
                ipAddress: ipAddress,
                payloadFilter: payloadFilter,
                payloadFields: payloadFields,
                filterMatch: filterMatch,
                eventTimeAfter: eventTimeAfter,
                eventTimeBefore: eventTimeBefore,
                endUserFacingOnly: endUserFacingOnly,
                view: view,
                groupType: groupType,
                status: status
            )
        )
    }
}
