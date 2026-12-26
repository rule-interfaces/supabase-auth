public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MFAFactor: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var status: String?
        public var friendlyName: String?
        public var factorType: String?
        public var webauthnCredential: String?
        public var phone: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastChallengedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: String? = nil,
            friendlyName: String? = nil,
            factorType: String? = nil,
            webauthnCredential: String? = nil,
            phone: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastChallengedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.status = status
            self.friendlyName = friendlyName
            self.factorType = factorType
            self.webauthnCredential = webauthnCredential
            self.phone = phone
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastChallengedAt = lastChallengedAt
        }
    }
}
