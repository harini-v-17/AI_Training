# Day 01 – Ollama Setup and Local LLM Testing

## Objective
To install Ollama, run a Large Language Model (LLM) locally, and test it using the command line and REST API.

## Tools and Technologies
- Ollama
- Llama 3.2
- PowerShell
- REST API
- Windows 11

## Tasks Completed

### 1. Ollama Installation
- Installed Ollama on Windows.
- Verified the installation using the version command.
- Checked whether the Ollama server was running.

**Command:**
```powershell
ollama --version
```

### 2. Model Download and Execution
- Downloaded and executed the Llama 3.2 model locally.

**Command:**
```powershell
ollama run llama3.2
```

- Tested the model with a sample prompt.
- Exited the interactive session using `/bye`.

### 3. Single-Prompt Testing
Executed a prompt directly through the terminal without entering interactive chat.

**Command:**
```powershell
ollama run llama3.2 "Write a short Python function to check if a number is prime."
```

### 4. REST API Testing
- Tested the Ollama REST API using PowerShell.
- Sent a chat request to the local Ollama API endpoint.
- Received and verified the model response successfully.

**API Endpoint:**
```text
http://localhost:11434/api/chat
```

**Model:** `llama3.2`

The complete PowerShell script is available in:

`scripts/ollama-api.ps1`

## Screenshots

| No. | Screenshot | Description |
|---|---|---|
| 01 | 01-ollama-version.png | Ollama version and server verification |
| 02 | 02-model-running.png | Successful Llama 3.2 model execution |
| 03 | 03-llama-chat.png | Interactive chat testing |
| 04 | 04-single-prompt.png | Single-prompt execution |
| 05 | 05-rest-api.png | REST API request and response |

## Result

Successfully installed Ollama, executed the Llama 3.2 model locally, tested single-prompt execution, and verified communication through the Ollama REST API.