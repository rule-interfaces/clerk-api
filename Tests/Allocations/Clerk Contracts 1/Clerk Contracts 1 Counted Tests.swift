#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Clerk_Contracts_1
    import Coder
    import Email
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Revoked invitation from its values`() {
            let address = Coder.Text<Email.Address>("a@example.com", read: { try Email.Address($0) })
            Self.record("ClerkContracts1.Invitations.Reply.Revoke.init(id:emailAddress:publicMetadata:createdAt:updatedAt:revoked:url:expiresAt:)", expected: 0) {
                Benchmark.consume(ClerkContracts1.Invitations.Reply.Revoke(id: "inv_1", emailAddress: address, publicMetadata: .string("a"), createdAt: 1, updatedAt: 1))
            }
        }
    }
#endif
