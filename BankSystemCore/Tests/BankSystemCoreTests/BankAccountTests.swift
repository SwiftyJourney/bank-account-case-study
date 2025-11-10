//
//  Copyright © Juan Francisco Dorado Torres. All rights reserved.
//

import Testing
import BankSystemCore

struct BankAccountTests {
  @Test func testBankAccountInit() async {
    let sut = makeSUT()

    await #expect(sut.owner == "Juan")
    await #expect(sut.accountNumber == "123")
    await #expect(sut.balance == 1000)
  }

  @Test func testDepositSuccess() async throws {
    let sut = makeSUT()

    try await sut.deposit(100)

    await #expect(sut.balance == 1100)
  }

  @Test func testDepositInvalidAmount() async throws {
    let sut = makeSUT()

    await #expect(throws: BankAccount.Error.invalidAmount) {
      try await sut.deposit(-1000)
    }
  }

  @Test func testWithdrawalSuccess() async throws {
    let sut = makeSUT()

    try await sut.withdraw(100)

    await #expect(sut.balance == 900)
  }

  @Test func testWithdrawalFailsWithInvalidAmount() async throws {
    let sut = makeSUT()

    await #expect(throws: BankAccount.Error.invalidAmount) {
      try await sut.withdraw(-100)
    }
  }
  
  @Test func testWithdrawalFailsWithInsufficientFunds() async throws {
    let sut = makeSUT()

    await #expect(throws: BankAccount.Error.insufficientFunds) {
      try await sut.withdraw(1001)
    }
  }
  
  @Test func testWithdrawalFailsWithAmountOf5000OrHigher() async throws {
    let sut = makeSUT(balance: 10_000)

    await #expect(throws: BankAccount.Error.fraudAlert) {
      try await sut.withdraw(5000)
    }
  }

  @Test func transferToAnotherBankAccountSuccess() async throws {
    let sut = makeSUT()
    let otherAccount = makeSUT(accountNumber: "456")

    try await sut.transfer(to: otherAccount, amount: 200)

    await #expect(sut.balance == 800)
    await #expect(otherAccount.balance == 1200)
  }

  @Test func transferToSameBankAccountFails() async throws {
    let sut = makeSUT()
    let otherAccount = makeSUT()

    await #expect(throws: BankAccount.Error.sameAccountTransfer) {
      try await sut.transfer(to: otherAccount, amount: 200)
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
