public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ClerkContracts2.OauthApplications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessTokens: AccessTokens.Interface, Sendable {
        public protocol Interface {
            var verify: ClerkContracts2.OauthApplications.AccessTokens.Verify { get }
        }
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens: HTTP.Interface {}
