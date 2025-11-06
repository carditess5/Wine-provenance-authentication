# Wine Provenance Authentication

A blockchain-based luxury beverage tracking platform that verifies wine authenticity, monitors storage conditions, and maintains comprehensive ownership history for collectors and connoisseurs.

## Overview

The Wine Provenance Authentication system provides an immutable record of wine bottles from production to consumption, ensuring authenticity and proper handling throughout the supply chain. By leveraging blockchain technology, this platform creates transparent, tamper-proof records that protect collectors from counterfeits and verify proper storage conditions.

## Key Features

### Authentication & Verification
- **Unique Wine Registration**: Each bottle receives a unique identifier tied to producer, vintage, and vineyard details
- **Digital Certificates**: Cryptographic proof of authenticity for high-value bottles
- **Counterfeit Prevention**: Immutable records prevent fraudulent duplication and forgery
- **Producer Verification**: Only authorized producers can register new bottles

### Storage Condition Monitoring
- **Temperature Tracking**: Record optimal storage temperature ranges and deviations
- **Humidity Monitoring**: Track humidity levels critical for cork integrity
- **Environmental History**: Complete storage condition timeline for each bottle
- **Alert System**: Notify owners of storage condition violations

### Ownership & Provenance
- **Transfer Documentation**: Complete ownership chain from producer to current holder
- **Transaction History**: All purchases, sales, and transfers recorded permanently
- **Collector Profiles**: Build reputation through verified ownership history
- **Estate Management**: Track large collections with detailed provenance

### Compliance & Reporting
- **Audit Trail**: Complete inspection and verification history
- **Export Documentation**: International shipping and customs records
- **Insurance Integration**: Verified provenance for insurance claims
- **Market Valuation**: Historical data supports accurate pricing

## Smart Contract Architecture

### Core Components

#### Wine Registration
- Bottle registration with unique identifiers
- Producer authentication and authorization
- Vintage, varietal, and vineyard metadata
- Initial authentication certificates

#### Storage Management
- Environmental condition logging
- Temperature and humidity thresholds
- Storage location tracking
- Condition violation alerts

#### Ownership Transfers
- Secure transfer protocols
- Price and transaction recording
- Authentication verification before transfer
- Transfer authorization mechanisms

#### Provenance Records
- Complete ownership history
- Storage location timeline
- Condition report history
- Authentication check records

## Use Cases

### Fine Wine Collectors
- Verify authenticity before purchase
- Track storage conditions across multiple cellars
- Document provenance for resale or estate planning
- Access complete bottle history

### Wine Producers
- Protect brand reputation through authentication
- Combat counterfeiting in luxury markets
- Maintain direct connection with collectors
- Monitor distribution channels

### Auction Houses
- Provide verified provenance to buyers
- Streamline authentication process
- Reduce fraud and disputes
- Build buyer confidence

### Wine Investment Funds
- Due diligence on portfolio acquisitions
- Monitor storage of investment-grade bottles
- Document condition for insurance
- Track market performance by provenance

## Technical Stack

- **Blockchain**: Stacks blockchain for secure, decentralized records
- **Smart Contracts**: Clarity language for predictable, secure logic
- **Storage**: On-chain metadata with off-chain detailed records
- **Integration**: APIs for IoT sensors and storage facilities

## Data Structure

### Wine Record
- Unique bottle ID
- Producer information
- Vintage and varietal details
- Production location
- Initial authentication data

### Storage Record
- Temperature readings
- Humidity measurements
- Storage facility information
- Condition violation flags
- Timestamp records

### Ownership Record
- Current owner address
- Previous owner history
- Transfer dates and prices
- Authentication confirmations

## Security Features

- **Immutable Records**: Blockchain ensures data cannot be altered
- **Access Control**: Only authorized users can update specific data
- **Multi-signature Transfers**: High-value bottles require multiple approvals
- **Audit Logging**: All actions tracked with timestamps and actors

## Getting Started

### Prerequisites
- Clarinet installed
- Stacks wallet configured
- Node.js and npm

### Installation

```bash
# Clone the repository
git clone https://github.com/carditess5/Wine-provenance-authentication.git

# Navigate to project directory
cd Wine-provenance-authentication

# Install dependencies
npm install

# Run contract checks
clarinet check
```

### Testing

```bash
# Run all tests
npm test

# Run specific test file
clarinet test tests/wine-authenticator_test.ts
```

## Contract Deployment

### Testnet Deployment
```bash
clarinet deploy --testnet
```

### Mainnet Deployment
```bash
clarinet deploy --mainnet
```

## API Integration

The smart contracts expose functions for:
- Registering new wine bottles
- Recording storage conditions
- Transferring ownership
- Querying provenance history
- Verifying authenticity

## Roadmap

### Phase 1: Core Authentication
- ✅ Basic bottle registration
- ✅ Producer authentication
- ✅ Ownership transfers
- ✅ Provenance tracking

### Phase 2: Enhanced Features
- IoT sensor integration
- Mobile authentication app
- Marketplace integration
- Insurance partnerships

### Phase 3: Ecosystem Expansion
- International shipping integration
- Auction house partnerships
- Cellar management tools
- Market analytics

## Contributing

Contributions are welcome! Please read our contributing guidelines and submit pull requests for any enhancements.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For questions, issues, or support:
- Open an issue on GitHub
- Contact the development team
- Check documentation at [project website]

## Acknowledgments

Built on the Stacks blockchain to provide secure, decentralized wine authentication and provenance tracking for the luxury beverage industry.
