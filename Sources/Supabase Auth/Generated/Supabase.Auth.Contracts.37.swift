public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseAuthContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var register: SupabaseAuthContracts.API.Oauth.Clients.Register { get }
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Clients: HTTP.Interface {}
