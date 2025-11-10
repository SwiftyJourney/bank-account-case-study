//
//  Copyright © Juan Francisco Dorado Torres. All rights reserved.
//

import Foundation

public final class BankAccount {
  public let owner: String
  public let accountNumber: String
  public private(set) var balance: Double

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
    self.balance = balance
  }

  static var fraudThreshold: Double { 5000 }

  public func deposit(_ amount: Double) throws {
    guard amount > 0 else { throw Error.invalidAmount }
    balance += amount
  }

  public func withdraw(_ amount: Double) throws {
    guard amount > 0 else {
      throw Error.invalidAmount
    }

    guard amount <= balance else {
      throw Error.insufficientFunds
    }

    guard amount < Self.fraudThreshold else {
      throw Error.fraudAlert
    }

    balance -= amount
  }

  public func transfer(to receiver: BankAccount, amount: Double) throws {
    guard accountNumber != receiver.accountNumber else {
      throw Error.sameAccountTransfer
    }

    try self.withdraw(amount)
    try receiver.deposit(amount)
  }
}
