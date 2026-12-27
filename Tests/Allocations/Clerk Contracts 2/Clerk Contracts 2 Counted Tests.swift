#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Clerk_Contracts_2
    import Clerk_Types
    import Coder
    import Email
    import Testing

    extension Allocations {
        @Test
        func `Entry to add to the waitlist in bulk`() {
            let address = Coder.Text<Email.Address>("a@example.com", read: { try Email.Address($0) })
            Self.record("ClerkContracts2.WaitlistEntries.Bulk.Request.CreateBody.init(emailAddress:notify:)", expected: 0) {
                Benchmark.consume(ClerkContracts2.WaitlistEntries.Bulk.Request.CreateBody(emailAddress: address))
            }
        }

        @Test
        func `Page of waitlist entries`() {
            let entries: [Clerk.WaitlistEntry] = []
            Self.record("ClerkContracts2.WaitlistEntries.Reply.List.init(data:totalCount:)", expected: 0) {
                Benchmark.consume(ClerkContracts2.WaitlistEntries.Reply.List(data: entries, totalCount: 0))
            }
        }
    }
#endif
