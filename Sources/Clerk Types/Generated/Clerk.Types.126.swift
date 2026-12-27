public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignUpVerifications: Hashable, Sendable, JSON.Coded {
        public var emailAddress: Clerk.SignUpVerification?
        public var phoneNumber: Clerk.SignUpVerification?
        public var web3Wallet: Clerk.SignUpVerification?
        public var externalAccount: JSON?

        public init(emailAddress: Clerk.SignUpVerification? = nil, phoneNumber: Clerk.SignUpVerification? = nil, web3Wallet: Clerk.SignUpVerification? = nil, externalAccount: JSON? = nil) {
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.web3Wallet = web3Wallet
            self.externalAccount = externalAccount
        }
    }
}
