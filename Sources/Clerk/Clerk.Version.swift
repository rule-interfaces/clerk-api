public import Clerk_Types
public import IETF_RFC_9110

extension Clerk {
    public enum Version {}
}

extension Clerk.Version {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Clerk-API-Version") }

    public static var current: String { "2026-11-18" }
}
