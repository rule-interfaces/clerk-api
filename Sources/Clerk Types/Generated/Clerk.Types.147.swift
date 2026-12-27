public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationWeb3: Hashable, Sendable, JSON.Coded {
        public var status: Clerk.VerificationWeb3.Status
        public var strategy: Clerk.VerificationWeb3.Strategy
        public var object: String?
        public var nonce: String?
        public var message: String?
        public var attempts: Int64?
        public var expireAt: Int64?
        public var verifiedAtClient: String?

        public init(
            status: Clerk.VerificationWeb3.Status,
            strategy: Clerk.VerificationWeb3.Strategy,
            object: String? = nil,
            nonce: String? = nil,
            message: String? = nil,
            attempts: Int64? = nil,
            expireAt: Int64? = nil,
            verifiedAtClient: String? = nil
        ) {
            self.status = status
            self.strategy = strategy
            self.object = object
            self.nonce = nonce
            self.message = message
            self.attempts = attempts
            self.expireAt = expireAt
            self.verifiedAtClient = verifiedAtClient
        }
    }
}

extension Clerk.VerificationWeb3.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            case "failed": .failed
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .verified: "verified"
        case .failed: "failed"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Clerk.VerificationWeb3.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "web3_metamask_signature": .web3MetamaskSignature
            case "web3_base_signature": .web3BaseSignature
            case "web3_coinbase_wallet_signature": .web3CoinbaseWalletSignature
            case "web3_okx_wallet_signature": .web3OkxWalletSignature
            case "web3_solana_signature": .web3SolanaSignature
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .web3MetamaskSignature: "web3_metamask_signature"
        case .web3BaseSignature: "web3_base_signature"
        case .web3CoinbaseWalletSignature: "web3_coinbase_wallet_signature"
        case .web3OkxWalletSignature: "web3_okx_wallet_signature"
        case .web3SolanaSignature: "web3_solana_signature"
        case .other(let value): value
        }
    }
}

extension Clerk.VerificationWeb3 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case failed
        case expired
        case other(String)
    }
}

extension Clerk.VerificationWeb3 {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case web3MetamaskSignature
        case web3BaseSignature
        case web3CoinbaseWalletSignature
        case web3OkxWalletSignature
        case web3SolanaSignature
        case other(String)
    }
}
