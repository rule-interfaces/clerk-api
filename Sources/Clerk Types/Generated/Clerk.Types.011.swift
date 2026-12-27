public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommerceCreditLedgerResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var payerId: String
        public var amount: Clerk.CommerceMoneyResponse
        public var sourceType: String
        public var sourceId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var note: String?

        public init(
            object: String,
            id: String,
            payerId: String,
            amount: Clerk.CommerceMoneyResponse,
            sourceType: String,
            sourceId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            note: String? = nil
        ) {
            self.object = object
            self.id = id
            self.payerId = payerId
            self.amount = amount
            self.sourceType = sourceType
            self.sourceId = sourceId
            self.createdAt = createdAt
            self.note = note
        }
    }
}
