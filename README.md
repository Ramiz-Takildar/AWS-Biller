# AWS Biller

Simple AWS billing report script for checking:

- AWS service-wise cost
- USD and INR conversion
- Monthly total spend
- Free tier / promotional credit usage visibility

---

## Features

- Shows AWS services currently generating billing records
- Displays:
  - Service Name
  - Cost in USD
  - Cost in INR
- Calculates total monthly spend
- Useful for:
  - AWS Free Tier accounts
  - AWS Promotional Credits ($200 credit accounts)
  - Personal cloud cost tracking

---

## Requirements

Install required dependencies:

```bash
brew install jq
```

Install AWS CLI:

```bash
brew install awscli
```

Configure AWS credentials:

```bash
aws configure
```

---

## Script

Save the script as:

```bash
aws_biller.sh
```

---

## Usage

Make executable:

```bash
chmod +x aws_biller.sh
```

Run:

```bash
./aws_biller.sh
```

---

## Optional Alias

Add alias for easy access:

```bash
echo "alias aws_biller='~/aws_biller.sh'" >> ~/.zshrc
source ~/.zshrc
```

Now run simply:

```bash
aws_biller
```

---

## Example Output

```text
SERVICE                                                      COST (USD)      COST (INR)
------------------------------------------------------- --------------- ---------------
AWS Lambda                                                     $0.00           ₹0.00
Amazon CloudFront                                              $0.00           ₹0.00
Amazon S3                                                      $0.01           ₹0.83

------------------------------------------------------- --------------- ---------------
TOTAL                                                          $0.01           ₹0.83
```

---

## Notes

- AWS Cost Explorer data may take several hours to update
- Free tier services may show:
  - `$0.00`
  - or may not appear immediately
- Services with non-zero cost are consuming:
  - AWS credits
  - or billable usage

---

## AWS Credits Tracking

Check remaining promotional/free credits here:

https://console.aws.amazon.com/billing/home#/credits

---

## Author

Ramiz Takildar
