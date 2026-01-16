# Shelter Donation Management System

A serverless donation management system built with AWS, Terraform, and TypeScript.

## Project Structure

```
donation-management-system/
├── README.md
├── .gitignore
├── package.json
├── tsconfig.json
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── dynamodb.tf
│   ├── lambda.tf
│   ├── api_gateway.tf
│   └── iam.tf
├── src/
│   ├── handlers/
│   │   ├── donations/
│   │   │   ├── create.ts
│   │   │   ├── list.ts
│   │   │   └── get.ts
│   │   ├── distributions/
│   │   │   ├── create.ts
│   │   │   └── list.ts
│   │   └── reports/
│   │       ├── inventory.ts
│   │       └── donors.ts
│   ├── models/
│   │   ├── donation.ts
│   │   └── distribution.ts
│   ├── services/
│   │   ├── dynamodb.ts
│   │   └── reports.ts
│   └── utils/
│       ├── response.ts
│       └── validation.ts
└── scripts/
    ├── build.sh
    └── deploy.sh
```

## Architecture

- **API Gateway**: REST API endpoints
- **Lambda Functions**: Serverless compute for business logic
- **DynamoDB**: NoSQL database with two tables:
  - `donations`: Stores donation records
  - `distributions`: Stores distribution records

## API Endpoints

### Donations
- `POST /donations` - Register a new donation
- `GET /donations` - List all donations
- `GET /donations/{id}` - Get specific donation

### Distributions
- `POST /distributions` - Log a distribution
- `GET /distributions` - List all distributions

### Reports
- `GET /reports/inventory` - Current inventory status by donation type
- `GET /reports/donors` - Total contributions by donor

## Setup Instructions

### Prerequisites
- Node.js 18+
- Terraform 1.0+
- AWS CLI configured
- AWS account with appropriate permissions

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/donation-management-system.git
cd donation-management-system
```

2. Install dependencies:
```bash
npm install
```

3. Configure AWS credentials:
```bash
aws configure
```

4. Initialize Terraform:
```bash
cd terraform
terraform init
```

5. Deploy infrastructure:
```bash
terraform plan
terraform apply
```

6. Build and deploy Lambda functions:
```bash
npm run build
npm run deploy
```

## Development

### Build TypeScript:
```bash
npm run build
```

### Run tests:
```bash
npm test
```

### Local development:
```bash
npm run dev
```

## Data Models

### Donation
```typescript
{
  id: string;
  donorName: string;
  donationType: 'money' | 'food' | 'clothing' | 'other';
  amount: number;
  quantity?: number;
  date: string;
  createdAt: string;
}
```

### Distribution
```typescript
{
  id: string;
  donationType: 'money' | 'food' | 'clothing' | 'other';
  amount: number;
  quantity?: number;
  date: string;
  createdAt: string;
}
```

## Environment Variables

Create a `.env` file:
```
AWS_REGION=us-east-1
DONATIONS_TABLE_NAME=donations
DISTRIBUTIONS_TABLE_NAME=distributions
```

## Key Files

### package.json
```json
{
  "name": "donation-management-system",
  "version": "1.0.0",
  "description": "Shelter donation management system",
  "main": "dist/index.js",
  "scripts": {
    "build": "tsc",
    "deploy": "sh scripts/deploy.sh",
    "test": "jest",
    "dev": "ts-node-dev src/index.ts"
  },
  "dependencies": {
    "@aws-sdk/client-dynamodb": "^3.400.0",
    "@aws-sdk/lib-dynamodb": "^3.400.0",
    "uuid": "^9.0.0"
  },
  "devDependencies": {
    "@types/aws-lambda": "^8.10.119",
    "@types/node": "^20.0.0",
    "@types/uuid": "^9.0.0",
    "typescript": "^5.0.0",
    "ts-node-dev": "^2.0.0",
    "jest": "^29.0.0",
    "@types/jest": "^29.0.0"
  }
}
```

### tsconfig.json
```json
{
  "compilerOptions": {
    "target": "ES2020",
    "module": "commonjs",
    "lib": ["ES2020"],
    "outDir": "./dist",
    "rootDir": "./src",
    "strict": true,
    "esModuleInterop": true,
    "skipLibCheck": true,
    "forceConsistentCasingInFileNames": true,
    "resolveJsonModule": true,
    "moduleResolution": "node"
  },
  "include": ["src/**/*"],
  "exclude": ["node_modules", "dist"]
}
```

### .gitignore
```
node_modules/
dist/
.env
*.log
.terraform/
*.tfstate
*.tfstate.backup
.terraform.lock.hcl
```

## License

MIT