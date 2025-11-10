//
//  Copyright © Juan Francisco Dorado Torres. All rights reserved.
//

import Testing
import BankSystemCore

struct BankAccountTests {
  @Test func testBankAccountInit() {
    let sut = makeSUT()

    #expect(sut.owner == "Juan")
    #expect(sut.accountNumber == "123")
    #expect(sut.balance == 1000)
  }

  @Test func testDepositSuccess() throws {
    let sut = makeSUT()

    try sut.deposit(100)

    #expect(sut.balance == 1100)
  }

  @Test func testDepositInvalidAmount() throws {
    let sut = makeSUT()

    #expect(throws: BankAccount.Error.invalidAmount) {
      try sut.deposit(-1000)
    }
  }

  @Test func testWithdrawalSuccess() throws {
    let sut = makeSUT()

    try sut.withdraw(100)

    #expect(sut.balance == 900)
  }

  // MARK: - Helpers

  private func makeSUT() -> BankAccount {
    let account = BankAccount(
      owner: "Juan",
      accountNumber: "123",
      balance: 1000
    )
    return account
  }
}
