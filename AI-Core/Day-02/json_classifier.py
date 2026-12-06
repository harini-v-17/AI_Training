
import os
import json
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

valid_count = 0

print("\nCUSTOMER SUPPORT TICKET - JSON CLASSIFICATION")
print("=" * 55)
print("Model:", MODEL)
print("Temperature:", TEMPERATURE)


# Process all five tickets
for ticket in tickets:

    ticket_id = ticket["id"]
    message = ticket["message"]

    prompt = f"""
You are a customer support ticket classifier.

Classify the ticket into exactly ONE category:
{", ".join(categories)}

Return only a valid JSON object with these three fields:
- ticket_id
- category
- reason

Use this format:
{{
    "ticket_id": "{ticket_id}",
    "category": "Billing",
    "reason": "The ticket concerns a payment issue."
}}

Ticket ID: {ticket_id}
Ticket Message: {message}
"""

    print("\n" + "-" * 55)
    print("Ticket ID:", ticket_id)

    try:
        response = client.chat.completions.create(
            model=MODEL,
            messages=[
                {"role": "user", "content": prompt}
            ],
            temperature=TEMPERATURE,
            response_format={"type": "json_object"}
        )

        output = response.choices[0].message.content.strip()
        result = json.loads(output)

        # Check required fields and values
        required_fields = {"ticket_id", "category", "reason"}

        is_valid = (
            required_fields.issubset(result.keys())
            and result["ticket_id"] == ticket_id
            and result["category"] in categories
            and isinstance(result["reason"], str)
            and bool(result["reason"].strip())
        )

        if is_valid:
            valid_count += 1
            print("Category:", result["category"])
            print("Reason:", result["reason"])
            print("JSON Status: Valid")
        else:
            print("JSON Status: Invalid")
            print("Reason: Missing or incorrect required fields.")

    except json.JSONDecodeError:
        print("JSON Status: Invalid")
        print("Reason: Response is not valid JSON.")

    except Exception as error:
        print("API Error:", error)


# Final JSON score
print("\n" + "=" * 55)
print("FINAL JSON VALIDATION RESULTS")
print("=" * 55)

print(f"Valid JSON Responses: {valid_count}/5")
print(f"JSON Accuracy: {valid_count * 20}%")
