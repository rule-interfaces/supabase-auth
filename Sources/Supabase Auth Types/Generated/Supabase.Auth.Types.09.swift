public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        public var identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var id: String?
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var identityData: JSON?
        public var provider: String?
        public var lastSignInAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(
            identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            id: String? = nil,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            identityData: JSON? = nil,
            provider: String? = nil,
            lastSignInAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil
        ) {
            self.identityId = identityId
            self.id = id
            self.userId = userId
            self.identityData = identityData
            self.provider = provider
            self.lastSignInAt = lastSignInAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.email = email
        }
    }
}
