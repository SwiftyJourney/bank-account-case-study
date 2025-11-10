//
//  Copyright © Juan Francisco Dorado Torres. All rights reserved.
//

import Foundation

public actor BankAccount {
  public let owner: String
  public let accountNumber: String
  private var _balance: Double

  public var balance: Double {
    _balance
  }

  public enum Error: Swift.Error {
    case insufficientFunds
    case invalidAmount
    case sameAccountTransfer
    case fraudAlert
  }

  public init(
    owner: String,
    accountNumber: String,
    balance: Double
  ) {
    self.owner = owner
    self.accountNumber = accountNumber
    self._balance = balance
  }

  static var fraudThreshold: Double { 5000 }

  public func deposit(_ amount: Double) throws {
    guard amount > 0 else { throw Error.invalidAmount }
    _balance += amount
  }

  public func withdraw(_ amount: Double) throws {
    guard amount > 0 else {
      throw Error.invalidAmount
    }

    guard amount <= _balance else {
      throw Error.insufficientFunds
    }

    guard amount < Self.fraudThreshold else {
      throw Error.fraudAlert
    }

    _balance -= amount
  }

  public func transfer(to receiver: BankAccount, amount: Double) async throws {
    guard accountNumber != receiver.accountNumber else {
      throw Error.sameAccountTransfer
    }

    // Perform validations on sender account
    guard amount > 0 else {
      throw Error.invalidAmount
    }

    guard amount <= _balance else {
      throw Error.insufficientFunds
    }

    guard amount < Self.fraudThreshold else {
      throw Error.fraudAlert
    }

    _balance -= amount
    try await receiver.deposit(amount)
  }
}
