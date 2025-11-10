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

  @Test func testWithdrawalFailsWithInvalidAmount() throws {
    let sut = makeSUT()

    #expect(throws: BankAccount.Error.invalidAmount) {
      try sut.withdraw(-100)
    }
  }
  
  @Test func testWithdrawalFailsWithInsufficientFunds() throws {
    let sut = makeSUT()

    #expect(throws: BankAccount.Error.insufficientFunds) {
      try sut.withdraw(1001)
    }
  }
  
  @Test func testWithdrawalFailsWithAmountOf5000OrHigher() throws {
    let sut = makeSUT(balance: 10_000)

    #expect(throws: BankAccount.Error.fraudAlert) {
      try sut.withdraw(5000)
    }
  }

  @Test func transferToAnotherBankAccountSuccess() throws {
    let sut = makeSUT()
    let otherAccount = makeSUT(accountNumber: "456")

    try sut.transfer(to: otherAccount, amount: 200)

    #expect(sut.balance == 800)
    #expect(otherAccount.balance == 1200)
  }

  @Test func transferToSameBankAccountFails() throws {
    let sut = makeSUT()
    let otherAccount = makeSUT()

    #expect(throws: BankAccount.Error.sameAccountTransfer) {
      try sut.transfer(to: otherAccount, amount: 200)
    }
  }

  // MARK: - Helpers

  private func makeSUT(accountNumber: String = "123", balance: Double = 1000) -> BankAccount {
    let account = BankAccount(
      owner: "Juan",
      accountNumber: accountNumber,
      balance: balance
    )
    return account
  }
}
