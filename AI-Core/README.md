AI-Core – AI Foundations & LLM Experiments

This repository contains my hands-on practice, assignments, and experiments from AI Foundations and Large Language Model (LLM) training.

The objective is to understand LLM concepts through practical implementation, API integration, prompt engineering, model testing, Retrieval-Augmented Generation (RAG), and Tool Calling.

Technologies Used

- Python
- Groq API
- Ollama – Llama 3.2
- Google Colab
- Sentence Transformers
- Embeddings and Vector Search
- JSON
- Tool Calling
- PowerShell
- Visual Studio Code
- Git and GitHub

---

Day-01 – Introduction to LLMs and API Experiments

Objective

To understand how to interact with Large Language Models using cloud-based APIs and locally running models.

1. Groq API Experiments

Explored Groq API integration using Python.

Activities:

- Connected Python applications to the Groq API.
- Tested basic API requests and chat completion.
- Experimented with different prompts and messages.
- Observed and handled model responses.

Execution:

Run the programs from the "Day-01/groq" directory.

python 1_groq_demo.py
python 2_groq_message_response.py
python 3_groq_chat.py
python request_api.py

2. Ollama – Local LLM Execution

Explored running Large Language Models locally using Ollama.

Activities:

- Installed and configured Ollama on Windows.
- Downloaded and executed the Llama 3.2 model.
- Interacted with the model through PowerShell.
- Explored local model responses and API functionality.

Model: Llama 3.2

API Endpoint: "http://localhost:11434"

Execution:

ollama run llama3.2
ollama list

---

Day-02 – Customer Support Ticket Classifier

Objective

To build a customer support ticket classifier using the Groq API and compare different prompting techniques.

Implementation

1. Test Ticket Preparation

- Created five fictional customer support tickets.
- Assigned reference categories: Account Access, Billing, Technical Issue, Refund, and Delivery.

2. Zero-Shot and Few-Shot Prompting

Tested both techniques using the same five tickets and compared the predicted categories against reference labels.

Prompting Technique| Accuracy
Zero-Shot| 3/5 (60%)
Few-Shot| 4/5 (80%)

Few-Shot prompting performed better in this experiment.

3. JSON Classification and Validation

- Implemented structured JSON classification.
- Generated "ticket_id", "category", and "reason" fields.
- Validated JSON syntax, required fields, and category values.

Results:

Test| Result
Total Tickets| 5
Valid JSON Responses| 5/5
JSON Validity| 100%

Limitation

The model occasionally misclassified tickets despite clear instructions. Predictions could also vary between executions, even with temperature set to zero.

Execution

Run from the AI-Core directory:

python .\Day-02\prompt_comparison.py
python .\Day-02\json_classifier.py

---

Day-03 – Retrieval-Augmented Generation (RAG)

Objective

To understand and implement Retrieval-Augmented Generation using customer support policy documents.

The exercise used an AcmeCloud customer support scenario to retrieve relevant policy information before generating answers.

Implementation

1. Policy Data Preparation

- Prepared customer support policy excerpts as the knowledge source.

2. Keyword-Based Retrieval

- Implemented keyword overlap retrieval to identify relevant policy excerpts.

3. Vector-Based Retrieval

- Used Sentence Transformers and embeddings to retrieve semantically relevant information.

4. Retrieval Comparison

- Compared keyword-based retrieval and vector search using the same customer question.

5. Grounded Answer Generation

- Combined retrieved policy excerpts and customer tickets in the LLM prompt.
- Instructed the model to answer using only the provided context and cite supporting policy IDs.

Key Learnings

- Understanding the RAG workflow.
- Difference between keyword and vector retrieval.
- How embeddings represent text as numerical vectors.
- Semantic similarity and information retrieval.
- Generating grounded responses using external knowledge.

---

Day-04 – Tool Calling with LLMs

Objective

To understand how Large Language Models interact with external functions through Tool Calling.

Implementation

- Explored tool definitions, descriptions, and parameters.
- Practiced identifying suitable tools based on user requests.
- Explored structured tool-call outputs.
- Examined how models generate arguments for selected tools.
- Understood how applications execute functions and return tool results to the LLM.

Tool Calling Workflow

1. User provides a request.
2. LLM analyses the request.
3. Model selects an appropriate tool.
4. Model generates structured arguments.
5. Application executes the corresponding function.
6. Tool result is returned to the LLM.
7. LLM generates the final response.

Key Learnings

- Understanding Tool Calling and function definitions.
- Tool selection based on user instructions.
- Structured arguments and JSON outputs.
- Interaction between LLMs and external functions.
- Difference between generating a tool call and executing a tool.

---

Repository Structure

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
├── Day-03/
│   ├── README.md
│   └── sessions_3_RAG.ipynb
│
├── Day-04/
│   ├── README.md
│   ├── screenshot1.png
│   ├── screenshot2.png
│   └── session_4.ipynb
│
└── README.md

---

Overall Key Learnings

Through these exercises, I gained practical experience in:

- LLM API integration and local model execution.
- Prompt engineering and model evaluation.
- Zero-Shot and Few-Shot prompting.
- Structured JSON generation and validation.
- Retrieval-Augmented Generation and vector search.
- Embeddings and semantic similarity.
- Grounded response generation.
- Tool Calling and external function integration.

Conclusion

These hands-on exercises provided practical exposure to Large Language Models, API integration, prompt engineering, RAG, and Tool Calling.

They helped me understand how LLMs interact with external information, generate structured outputs, and use external functions to extend their capabilities.

This repository will be updated with upcoming training assignments and experiments.
