public import Clerk_Contracts_1
public import Clerk_Types
public import Coder
public import IETF_RFC_3339
public import JSON

extension Clerk.Path {
    public struct Session: Sendable {
        package let contract: ClerkContracts.API
        package let sessionId: String
    }
}

extension Clerk.Path {
    public func session(_ sessionId: String) -> Clerk.Path.Session { .init(contract: contract, sessionId: sessionId) }
}

extension Clerk.Path.Session {
    public func get() async throws(Clerk.Failure) -> Clerk.Session { try await self.contract.sessions.get(sessionId: self.sessionId) }

    public func update(expireAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) async throws(Clerk.Failure) -> Clerk.Session {
        try await self.contract.sessions.update(sessionId: self.sessionId, ClerkContracts1.Sessions.Request.Update(expireAt: expireAt))
    }

    public func refresh(
        expiredToken: String,
        refreshToken: String,
        requestOrigin: String,
        requestHeaders: JSON? = nil,
        format: ClerkContracts1.Sessions.Request.Refresh.Format? = nil,
        requestOriginatingIp: String? = nil
    ) async throws(Clerk.Failure) -> Clerk.SessionRefresh {
        try await self.contract.sessions.refresh(
            sessionId: self.sessionId,
            ClerkContracts1.Sessions.Request.Refresh(
                expiredToken: expiredToken,
                refreshToken: refreshToken,
                requestOrigin: requestOrigin,
                requestHeaders: requestHeaders,
                format: format,
                requestOriginatingIp: requestOriginatingIp
            )
        )
    }

    public func revoke(resetDeviceTrust: Bool? = nil, resetClientTrust: Bool? = nil) async throws(Clerk.Failure) -> Clerk.Session {
        try await self.contract.sessions.revoke(sessionId: self.sessionId, ClerkContracts1.Sessions.Request.Revoke(resetDeviceTrust: resetDeviceTrust, resetClientTrust: resetClientTrust))
    }
}
