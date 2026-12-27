public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.BetaFeatures {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InstanceSettings: InstanceSettings.Interface, Sendable {
        public protocol Interface {
            func update(_ request: ClerkContracts1.BetaFeatures.InstanceSettings.Request.Update) async throws(Clerk.Failure) -> ClerkContracts1.BetaFeatures.InstanceSettings.Reply.Update
        }
    }
}

extension ClerkContracts1.BetaFeatures.InstanceSettings: HTTP.Interface {}

extension ClerkContracts1.BetaFeatures.InstanceSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/beta_features/instance_settings"
        HTTP.Body.json(ClerkContracts1.BetaFeatures.InstanceSettings.Request.Update.self)
    }
}

extension ClerkContracts1.BetaFeatures.InstanceSettings {
    public enum Request {}
}

extension ClerkContracts1.BetaFeatures.InstanceSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var restrictedToAllowlist: Bool?
        public var fromEmailAddress: String?
        public var progressiveSignUp: Bool?
        public var testMode: Bool?

        public init(restrictedToAllowlist: Bool? = nil, fromEmailAddress: String? = nil, progressiveSignUp: Bool? = nil, testMode: Bool? = nil) {
            self.restrictedToAllowlist = restrictedToAllowlist
            self.fromEmailAddress = fromEmailAddress
            self.progressiveSignUp = progressiveSignUp
            self.testMode = testMode
        }
    }
}

extension ClerkContracts1.BetaFeatures.InstanceSettings {
    public enum Reply {}
}

extension ClerkContracts1.BetaFeatures.InstanceSettings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var restrictedToAllowlist: Bool?
        public var fromEmailAddress: String?
        public var progressiveSignUp: Bool?
        public var enhancedEmailDeliverability: Bool?

        public init(
            object: String? = nil,
            id: String? = nil,
            restrictedToAllowlist: Bool? = nil,
            fromEmailAddress: String? = nil,
            progressiveSignUp: Bool? = nil,
            enhancedEmailDeliverability: Bool? = nil
        ) {
            self.object = object
            self.id = id
            self.restrictedToAllowlist = restrictedToAllowlist
            self.fromEmailAddress = fromEmailAddress
            self.progressiveSignUp = progressiveSignUp
            self.enhancedEmailDeliverability = enhancedEmailDeliverability
        }
    }
}
