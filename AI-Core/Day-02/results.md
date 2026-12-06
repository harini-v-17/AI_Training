# Day-02 – Support Ticket Classifier Results

## Model Configuration
- Model: llama3.2
- Temperature: 0
- Stream: false

## 1. Zero-Shot Results
- Correct predictions: 3/5
- Accuracy: 60%

## 2. Few-Shot Results
- Correct predictions: 4/5
- Accuracy: 80%

## 3. JSON Template Results
- Valid JSON responses: 5/5
- JSON validity: 100%

## 4. Limitation

The model sometimes misclassifies customer support tickets. For example, the delivery-related ticket (T05) was classified as Technical Issue instead of Delivery. Also, the classification scores varied between executions, even with temperature set to 0.

## 5. Observation

Few-Shot prompting achieved a higher score than Zero-Shot prompting in the latest execution. All five JSON responses were syntactically valid.