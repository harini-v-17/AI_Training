
import os
import json
import re
from pathlib import Path
from groq import Groq

# Groq API configuration
API_KEY = os.environ.get("GROQ_API_KEY")

if not API_KEY:
    raise ValueError("Please set GROQ_API_KEY in PowerShell.")

client = Groq(api_key=API_KEY)

MODEL = "openai/gpt-oss-120b"
TEMPERATURE = 0

# Load five tickets
BASE_DIR = Path(__file__).resolve().parent

with open(BASE_DIR / "tickets.json", "r", encoding="utf-8") as file:
    data = json.load(file)

tickets = data["tickets"]
categories = data["categories"]


# Extract the predicted category
def extract_category(response):
    cleaned = response.strip().lower()

    for category in categories:
        if category.lower() in cleaned:
            return category

    return "Unrecognized"


# Send prompt to Groq
def get_prediction(prompt):
    response = client.chat.completions.create(
        model=MODEL,
        messages=[{"role": "user", "content": prompt}],
        temperature=TEMPERATURE,
        max_completion_tokens=150
    )

    return response.choices[0].message.content.strip()


# Zero-Shot prompt
def zero_shot_prompt(message):
    return f"""
You are a customer support ticket classifier.

Classify this ticket into exactly ONE of these categories:
{", ".join(categories)}

Return only the category name. No explanation.

Ticket: {message}
"""


# Few-Shot prompt
def few_shot_prompt(message):
    return f"""
You are a customer support ticket classifier.

Choose exactly ONE category:
{", ".join(categories)}

Examples:

Ticket: I forgot my password and cannot access my account.
Category: Account Access

Ticket: My subscription payment was charged twice.
Category: Billing

Ticket: The application crashes whenever I open it.
Category: Technical Issue

Ticket: I received a damaged item and want my money back.
Category: Refund

Ticket: My package has not arrived on the expected date.
Category: Delivery

Classify this new ticket.

Ticket: {message}

Return only the category name.
"""


# Compare both prompting methods
zero_score = 0
few_score = 0

print("\nCUSTOMER SUPPORT TICKET CLASSIFICATION")
print("=" * 55)
print("Model:", MODEL)
print("Temperature:", TEMPERATURE)

for ticket in tickets:

    ticket_id = ticket["id"]
    message = ticket["message"]
    expected = ticket["expected_category"]

    zero_response = get_prediction(zero_shot_prompt(message))
    few_response = get_prediction(few_shot_prompt(message))

    zero_category = extract_category(zero_response)
    few_category = extract_category(few_response)

    zero_correct = zero_category == expected
    few_correct = few_category == expected

    if zero_correct:
        zero_score += 1

    if few_correct:
        few_score += 1

    print("\n" + "-" * 55)
    print(f"Ticket ID: {ticket_id}")
    print(f"Expected Category: {expected}")
    print(f"Zero-Shot Prediction: {zero_category} "
          f"({'Correct' if zero_correct else 'Incorrect'})")
    print(f"Few-Shot Prediction: {few_category} "
          f"({'Correct' if few_correct else 'Incorrect'})")


# Final scores
print("\n" + "=" * 55)
print("FINAL COMPARISON")
print("=" * 55)

print(f"Zero-Shot Score: {zero_score}/5")
print(f"Zero-Shot Accuracy: {zero_score * 20}%")

print(f"Few-Shot Score: {few_score}/5")
print(f"Few-Shot Accuracy: {few_score * 20}%")

if few_score > zero_score:
    print("\nResult: Few-Shot performed better.")
elif zero_score > few_score:
    print("\nResult: Zero-Shot performed better.")
else:
    print("\nResult: Both methods achieved the same score.")
