//
//  Copyright © Juan Francisco Dorado Torres. All rights reserved.
//

import Testing
import BankSystemCore

struct BankAccountTests {
  @Test func testBankAccountInit() {
    let account = BankAccount(
      owner: "Juan",
      accountNumber: "123",
      balance: 1000
    )

    #expect(account.owner == "Juan")
    #expect(account.accountNumber == "123")
    #expect(account.balance == 1000)
  }

  @Test func testDepositSuccess() throws {
    let account = BankAccount(
      owner: "Juan",
      accountNumber: "123",
      balance: 1000
    )

    try account.deposit(100)

    #expect(account.balance == 1100)
  }

  @Test func testDepositInvalidAmount() throws {
    let account = BankAccount(
      owner: "Juan",
      accountNumber: "123",
      balance: 1000
    )

    #expect(throws: BankAccount.Error.invalidAmount) {
      try account.deposit(-1000)
    }
  }
}
