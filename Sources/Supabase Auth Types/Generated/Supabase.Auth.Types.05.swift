public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MFARecoveryCodesStatus: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var type: String?
        public var total: Int64?
        public var remaining: Int64?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, type: String? = nil, total: Int64? = nil, remaining: Int64? = nil) {
            self.id = id
            self.type = type
            self.total = total
            self.remaining = remaining
        }
    }
}
