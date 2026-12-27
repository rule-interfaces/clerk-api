public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BlocklistIdentifiers: BlocklistIdentifiers.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Clerk.Failure) -> Clerk.BlocklistIdentifiers
            func create(_ request: ClerkContracts1.BlocklistIdentifiers.Request.Create) async throws(Clerk.Failure) -> Clerk.BlocklistIdentifier
            func delete(identifierId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts1.BlocklistIdentifiers: HTTP.Interface {}

extension ClerkContracts1.BlocklistIdentifiers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/blocklist_identifiers"
    }
}

extension ClerkContracts1.BlocklistIdentifiers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/blocklist_identifiers"
        HTTP.Body.json(ClerkContracts1.BlocklistIdentifiers.Request.Create.self)
    }
}

extension ClerkContracts1.BlocklistIdentifiers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/blocklist_identifiers"
        \.identifierId
    }
}

extension ClerkContracts1.BlocklistIdentifiers {
    public enum Request {}
}

extension ClerkContracts1.BlocklistIdentifiers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var identifier: String

        public init(identifier: String) {
            self.identifier = identifier
        }
    }
}
