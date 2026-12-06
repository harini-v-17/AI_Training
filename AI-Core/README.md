
# AI-Core – AI Foundations & LLM Experiments

This repository contains my hands-on practice and assignments from AI Foundations and Large Language Model (LLM) training.

The purpose of this repository is to understand LLM concepts through practical experiments, API integration, prompt engineering, model testing, and output evaluation.

## Technologies Used

- Python
- Groq API
- Ollama
- Llama 3.2
- PowerShell
- JSON
- Visual Studio Code
- Git and GitHub

---

# Day-01 – Introduction to LLMs and API Experiments

## Objective

To understand how to interact with Large Language Models using cloud-based APIs and locally running models.

## 1. Groq API Experiments

Explored Groq API integration using Python and performed different experiments with LLMs.

### Activities

- Connected Python applications to the Groq API.
- Tested basic Groq API requests.
- Explored chat completion functionality.
- Experimented with different prompts and messages.
- Executed API requests and observed model responses.
- Practiced handling API responses using Python.

### Implementation

Groq API was used to send prompts to a language model and receive generated responses.

### Execution

Run the Python programs from the terminal:

```powershell
python 1_groq_demo.py
python 2_groq_message.py
python 3_groq_chat.py
python request_api.py
```

Note: Run the commands from the corresponding `Day-01/groq` directory. Use the actual filenames in your folder if they differ.

## 2. Ollama – Local LLM Execution

Explored Ollama to understand how to run Large Language Models locally.

### Activities

- Installed and configured Ollama on Windows.
- Downloaded and executed the Llama 3.2 model.
- Interacted with the model through PowerShell.
- Explored local model responses.
- Tested Ollama API functionality.
- Captured the model output for reference.

### Model Used

- Llama 3.2

### Ollama API

```text
http://localhost:11434
```

### Execution

Start the Ollama model using PowerShell:

```powershell
ollama run llama3.2
```

To check available models:

```powershell
ollama list
```

---

# Day-02 – Customer Support Ticket Classifier

## Objective

To build and test a customer support ticket classifier using prompt engineering techniques and the Groq API.

The assignment focused on comparing Zero-Shot and Few-Shot prompting and testing structured JSON responses.

## 1. Test Ticket Preparation

Created five fictional customer support tickets and assigned reference categories before running the model.

Each ticket contains:

- Ticket ID
- Customer message
- Expected category

The categories used were:

- Account Access
- Billing
- Technical Issue
- Refund
- Delivery

The reference labels were used to evaluate the model's classification accuracy.

## 2. Zero-Shot and Few-Shot Prompt Comparison

Tested two prompting techniques using the same five tickets.

### Zero-Shot Prompting

The model was given classification instructions and the list of available categories without example classifications.

### Few-Shot Prompting

The model was provided with example tickets and their corresponding categories before classifying the test tickets.

### Evaluation

Both approaches were tested using the same Groq model and settings.

The predicted categories were compared with the reference labels to calculate accuracy.

### Results

| Prompting Technique | Score |
|---|---|
| Zero-Shot | 3/5 (60%) |
| Few-Shot | 4/5 (80%) |

Few-Shot prompting performed better in the recorded experiment.

## 3. JSON Classification and Validation

Tested structured JSON output by providing a JSON template in the classification prompt.

The model was instructed to return the following fields:

- `ticket_id`
- `category`
- `reason`

All five tickets were processed using the Groq API.

### JSON Validation

The responses were checked for valid JSON syntax and the required fields and category values.

### Result

| Test | Result |
|---|---|
| Total Tickets | 5 |
| Valid JSON Responses | 5/5 |
| JSON Validity | 100% |

## 4. Limitation

The model sometimes misclassified customer support tickets even when the prompts were clear.

For example, a delivery-related ticket was classified as a Technical Issue in an earlier experiment.

The predictions could also vary between executions despite keeping the temperature at zero.

This shows that prompt engineering alone does not guarantee perfectly accurate classification.

## 5. Execution

Run the following commands from the `AI-Core` directory:

### Prompt Comparison

```powershell
python .\Day-02\prompt_comparison.py
```

### JSON Classification

```powershell
python .\Day-02\json_classifier.py
```

The results are displayed in the terminal and manually saved in their respective output text files.

---

# Repository Structure

```text
AI-Core/
│
├── Day-01/
│   ├── groq/
│   │   ├── 1_groq_demo.py
│   │   ├── 1_output.txt
│   │   ├── 2_groq_message_response.py
│   │   ├── 2_output.txt
│   │   ├── 3_groq_chat.py
│   │   ├── 3_output.txt
│   │   ├── 4_output.txt
│   │   └── request_api.py
│   │
│   └── ollama/
│       └── ollama_output.txt
│
├── Day-02/
│   ├── prompt_comparison.py
│   ├── shot_output.txt
│   ├── json_classifier.py
│   ├── json_output.txt
│   └── tickets.json
│
└── README.md
```

---

# Key Learnings

Through these practical exercises, I learned:

- How to connect Python applications with LLM APIs.
- How to interact with cloud-based and local language models.
- How to execute LLMs using Ollama.
- How to write effective prompts for classification tasks.
- The difference between Zero-Shot and Few-Shot prompting.
- How to evaluate model predictions using reference labels.
- How to generate and validate structured JSON responses.
- The importance of evaluating model limitations and output reliability.

---

# Conclusion

These exercises provided practical experience with Large Language Models, API integration, prompt engineering, model execution, and response evaluation.

The repository will be updated with upcoming training assignments and experiments.

