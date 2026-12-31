# Asset record format

Every file uploaded to `incoming/` is a CSV with a header row, UTF-8 encoded. Each row is one device.

## Fields

| Field | Required | Rule | Example |
|---|---|---|---|
| serial_number | Yes | Letters, digits and dashes, 1 to 50 characters. Unique: this is the table key | `PF3K9X2A` |
| device_type | Yes | One of: laptop, desktop, monitor, phone, tablet | `laptop` |
| make | Yes | Text, 1 to 50 characters | `Lenovo` |
| model | Yes | Text, 1 to 100 characters | `ThinkPad T14 Gen 5` |
| purchase_date | Yes | Date as YYYY-MM-DD, not in the future | `2026-11-18` |
| cost | Yes | A number, 0 or more, up to 2 decimals, in euro | `1249.00` |
| assigned_user | No | Email address, or empty for unassigned stock | `j.murphy@lab.example` |

Example file:

```
serial_number,device_type,make,model,purchase_date,cost,assigned_user
PF3K9X2A,laptop,Lenovo,ThinkPad T14 Gen 5,2026-11-18,1249.00,j.murphy@lab.example
CN0D7M41,monitor,Dell,P2425H,2026-11-18,219.99,
```

## How duplicates are handled

`serial_number` is the idempotency key. The registrar only writes a device if that serial number is not already in the table. A repeated serial, in the same file or a later one, is ignored, not overwritten.

## Rejection reasons

A row that breaks a rule is written to `rejected/` with one of these reasons:

- `missing serial_number` (or the name of any other missing required field)
- `invalid serial_number`
- `invalid device_type`
- `invalid purchase_date`
- `purchase_date in the future`
- `invalid cost`
- `invalid assigned_user`

A whole file is rejected, before any row is read, if it has no header row, the header is missing a required column, or it is larger than 5 MB.

## Rejected and failed are different

- **Rejected:** the data is wrong. It will never succeed as it is, so it is not retried. A person fixes the row and uploads it again.
- **Failed:** the data is fine but saving it went wrong, for example the table was briefly unavailable. The message is retried 3 times, then moved to the dead-letter queue for someone to look at.

All data in this project is made up.
