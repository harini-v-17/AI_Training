# Day-02 – Support Ticket Classifier

## Objective
Test a customer support ticket classifier using Zero-Shot and Few-Shot prompting and evaluate its JSON output.

## Model Configuration
- Model: llama3.2 (Ollama)
- Temperature: 0
- Stream: false

## Tasks Completed
1. Created five fictional support tickets with reference labels.
2. Designed Zero-Shot and Few-Shot prompts.
3. Tested all five tickets using both prompting techniques.
4. Compared model predictions against reference labels.
5. Tested structured JSON output using a JSON prompt.
6. Validated the JSON responses using PowerShell.

## Results

| Test | Score |
|---|---|
| Zero-Shot Classification | 3/5 |
| Few-Shot Classification | 4/5 |
| Valid JSON Responses | 5/5 |

Scores represent the latest execution.

## Limitation
The model sometimes misclassifies support tickets. For example, it classified the delivery-related ticket as a Technical Issue. Results also varied between executions despite using temperature 0.

## Files
- `tickets.md` – Test tickets and reference labels.
- `prompts.md` – Zero-Shot, Few-Shot and JSON prompts.
- `results.md` – Classification results and observations.
- `scripts/test-classifier.ps1` – PowerShell testing script.
- `screenshots/` – Execution evidence.

## Conclusion
Few-Shot prompting performed better than Zero-Shot prompting in the latest execution. All five JSON responses were syntactically valid.