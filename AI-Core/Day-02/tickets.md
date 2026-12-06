# Day-02 – Support Ticket Test Dataset

## Objective
To evaluate the ability of an LLM to classify customer support tickets into predefined categories.

## Classification Categories
- Account Access
- Billing
- Technical Issue
- Refund
- Delivery

## Test Tickets and Reference Labels

| Ticket ID | Customer Ticket | Reference Label |
|---|---|---|
| T01 | I forgot my password and cannot log in, even after trying the password reset option. | Account Access |
| T02 | I was charged twice for the same subscription this month. | Billing |
| T03 | The application crashes whenever I click the upload button. | Technical Issue |
| T04 | I received a damaged product and would like my money back. | Refund |
| T05 | My order was supposed to arrive yesterday, but the tracking status hasn't changed. | Delivery |

## Note
All five reference labels were assigned before running the model. They will be used as the ground truth for evaluating classification performance.