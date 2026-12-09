# Day 03 – Retrieval-Augmented Generation (RAG)

## Overview

This exercise focuses on implementing and understanding Retrieval-Augmented Generation (RAG). RAG combines information retrieval with Large Language Models (LLMs) to generate answers based on relevant external documents.

The implementation uses a customer support ticket scenario for AcmeCloud, where the assistant retrieves relevant policy information before generating an answer.

## Objectives

- Understand the basic RAG workflow.
- Prepare and process policy documents.
- Implement keyword-based retrieval.
- Implement vector-based retrieval using embeddings.
- Compare keyword and vector retrieval results.
- Generate grounded answers using an LLM.
- Evaluate how retrieved context affects answer quality.

## Technologies Used

- Python
- Google Colab
- Sentence Transformers
- Vector Search
- Embeddings
- Large Language Model (LLM)
- Retrieval-Augmented Generation (RAG)

## Implementation

### 1. Policy Data Preparation
Prepared customer support policy excerpts to serve as the knowledge source for answering customer queries.

### 2. Keyword-Based Retrieval
Implemented keyword overlap retrieval to identify relevant policy excerpts based on matching words in the customer query.

### 3. Vector-Based Retrieval
Used sentence embeddings and vector similarity search to retrieve semantically relevant policy excerpts.

### 4. Retrieval Comparison
Compared keyword-based retrieval and vector search using the same customer question and evaluated the retrieved policy excerpts.

### 5. Grounded Answer Generation
Constructed a RAG prompt containing the retrieved policy excerpts and customer ticket. The LLM was instructed to answer using only the supplied policy information and cite supporting policy IDs.

## Results

The implementation successfully demonstrated the RAG workflow:

- Retrieved relevant policy excerpts using keyword overlap.
- Retrieved relevant policy excerpts using vector search.
- Compared the retrieval results.
- Generated answers using retrieved policy context.
- Applied grounding instructions to reduce unsupported answers.

## Key Learnings

- RAG improves the relevance of LLM responses by providing external context.
- Keyword retrieval relies on word matching.
- Vector retrieval uses semantic similarity.
- Embeddings represent text as numerical vectors.
- Grounded prompting helps reduce unsupported or invented information.
- Retrieval quality directly affects the quality of generated answers.

## Files

- `Day-03-RAG-Implementation.ipynb` – Complete implementation with code and execution outputs.

## Conclusion

This exercise provided practical experience with Retrieval-Augmented Generation, including document retrieval, embeddings, vector search, and grounded LLM response generation. It demonstrated how external knowledge can be connected to an LLM to answer customer support questions more accurately.
