public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Web3Wallet: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.Web3Wallet.Object
        public var web3Wallet: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var id: String?
        public var verification: Clerk.Web3Wallet.Verification?

        public init(web3Wallet: String, createdAt: Int64, updatedAt: Int64, id: String? = nil, verification: Clerk.Web3Wallet.Verification? = nil) {
            self.web3Wallet = web3Wallet
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.id = id
            self.verification = verification
            self.object = .web3Wallet
        }

        private init(object: Clerk.Web3Wallet.Object, web3Wallet: String, createdAt: Int64, updatedAt: Int64, id: String?, verification: Clerk.Web3Wallet.Verification?) {
            self.object = object
            self.web3Wallet = web3Wallet
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.id = id
            self.verification = verification
        }
    }
}

extension Clerk.Web3Wallet.Object {
    public var description: String { rawValue }
}

extension Clerk.Web3Wallet.Verification {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("verified") && json["strategy"] == .string("admin") { return .verificationAdmin(try Clerk.VerificationAdmin.coder.parse(json: json)) }
                if json.isObject && Clerk.has(json, ["status", "strategy"]) { return .verificationWeb3(try Clerk.VerificationWeb3.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .verificationWeb3(let value): try Clerk.VerificationWeb3.coder.json(value)
                case .verificationAdmin(let value): try Clerk.VerificationAdmin.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Clerk.Web3Wallet {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case web3Wallet = "web3_wallet"
    }
}

extension Clerk.Web3Wallet {
    public enum Verification: Hashable, Sendable, JSON.Coded {
        indirect case verificationWeb3(Clerk.VerificationWeb3)
        indirect case verificationAdmin(Clerk.VerificationAdmin)
        case other(JSON)
    }
}
