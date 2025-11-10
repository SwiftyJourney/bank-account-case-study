//
//  Copyright © Juan Francisco Dorado Torres. All rights reserved.
//

import Foundation

public final class BankAccount {
  public let owner: String
  public let accountNumber: String
  private var _balance: Double
  private let lock = NSLock()

  public var balance: Double {
    lock.lock()
    defer { lock.unlock() }
    return _balance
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
    lock.lock()
    defer { lock.unlock() }

    guard amount > 0 else { throw Error.invalidAmount }
    _balance += amount
  }

  public func withdraw(_ amount: Double) throws {
    lock.lock()
    defer { lock.unlock() }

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

  public func transfer(to receiver: BankAccount, amount: Double) throws {
    guard accountNumber != receiver.accountNumber else {
      throw Error.sameAccountTransfer
    }

    // Prevent deadlock by always locking accounts in a consistent order
    // We use accountNumber to determine the order
    let shouldLockSelfFirst = accountNumber < receiver.accountNumber

    let firstLock = shouldLockSelfFirst ? lock : receiver.lock
    let secondLock = shouldLockSelfFirst ? receiver.lock : lock

    firstLock.lock()
    secondLock.lock()
    defer {
      secondLock.unlock()
      firstLock.unlock()
    }

    // Perform the transfer with both locks held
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
    receiver._balance += amount
  }
}
