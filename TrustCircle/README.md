# TrustCircle STX

A decentralized peer-to-peer lending network on Stacks blockchain. TrustCircle allows you to create private lending circles with friends, family, or trusted community members to track informal loans and IOUs transparently.

## Features

- **Private Lending Circles**: Establish exclusive groups for trusted peer-to-peer lending
- **Peer Management**: Invite and manage members in your lending network
- **Loan Tracking**: Record and track all loans between circle members
- **Net Position Calculation**: Automatic calculation of who owes whom in the circle

## Contract Functions

### Public Functions

#### `establish-circle`
```clarity
(establish-circle (label (string-ascii 50)))
```
Creates a new lending circle with a custom name. You become the founder with invitation privileges.

#### `invite-peer`
```clarity
(invite-peer (circle-id uint) (new-peer principal))
```
Invites a trusted person to join your lending circle. Only the founder can send invitations.

#### `record-loan`
```clarity
(record-loan (circle-id uint) (loan-value uint) (borrower principal))
```
Records a loan transaction between you and another peer. The loan value is split evenly for tracking purposes.

### Read-Only Functions

#### `retrieve-circle`
```clarity
(retrieve-circle (circle-id uint))
```
Gets information about a lending circle including its label, founder, and operational status.

#### `retrieve-position`
```clarity
(retrieve-position (circle-id uint) (peer principal))
```
Returns the net lending position for any peer in the circle (positive = owed money, negative = owes money).

#### `retrieve-circle-counter`
```clarity
(retrieve-circle-counter)
```
Shows the total number of lending circles created on the platform.

## 🚀 Getting Started

1. Deploy TrustCircle contract to Stacks
2. Establish your first circle: `establish-circle`
3. Invite trusted peers: `invite-peer`
4. Start recording loans between members

## 💡 Use Cases

- **Friend Groups**: Track dinner splits, shared purchases, and small loans
- **Family Networks**: Manage informal family lending without awkwardness
- **Community Lending**: Create ROSCAs (Rotating Savings and Credit Associations)
- **Roommate Expenses**: Track rent contributions and shared bills

## 📊 Understanding Net Positions

When a loan is recorded:
- **Lender's position**: Increases (they're owed money)
- **Borrower's position**: Decreases (they owe money)
- Net position = Sum of all lending minus borrowing

Example: Carlos lends 2000 STX to Diana
- Carlos net position: +1000 STX
- Diana net position: -1000 STX

A positive position means you've lent more than borrowed.
A negative position means you've borrowed more than lent.

## 🔒 Trust Model

TrustCircle is built on:
- **Invitation-only circles**: Only founders can add peers
- **Transparency**: All members can view circle positions
- **Immutable records**: Blockchain ensures loan history cannot be altered
- **Voluntary compliance**: This tracks IOUs; enforcement is off-chain

## ⚠️ Important Notes

- This contract tracks loans but doesn't enforce repayment
- Designed for informal lending between trusted parties
- Consider legal implications in your jurisdiction
- Not a substitute for formal lending agreements

## 🌟 Why TrustCircle?

Traditional lending apps are centralized and sell your data. TrustCircle puts you in control with:
- No intermediaries or fees
- Complete privacy
- Transparent tracking
- Community-driven trust
