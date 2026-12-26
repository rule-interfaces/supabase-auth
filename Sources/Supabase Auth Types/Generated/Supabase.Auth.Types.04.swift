public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MFARecoveryCodes: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var type: String?
        public var friendlyName: String?
        public var total: Int64?
        public var codes: [String]?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, type: String? = nil, friendlyName: String? = nil, total: Int64? = nil, codes: [String]? = nil) {
            self.id = id
            self.type = type
            self.friendlyName = friendlyName
            self.total = total
            self.codes = codes
        }
    }
}
