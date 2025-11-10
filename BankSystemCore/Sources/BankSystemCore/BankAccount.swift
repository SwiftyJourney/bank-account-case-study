//
//  Copyright © Juan Francisco Dorado Torres. All rights reserved.
//

import Foundation

final class BankAccount {
  let owner: String
  let accountNumber: String
  var balance: Double

  enum Error: Swift.Error {
    case insufficientFunds
    case invalidAmount
    case sameAccountTransfer
    case fraudAlert
  }

  init(
    owner: String,
    accountNumber: String,
    balance: Double
  ) {
    self.owner = owner
    self.accountNumber = accountNumber
    self.balance = balance
  }

  func deposit(_ amount: Double) {
    balance += amount
  }

  func withdraw(_ amount: Double) {
    balance -= amount
  }

  func transfer(to receiver: BankAccount, amount: Double) {

  }
}
