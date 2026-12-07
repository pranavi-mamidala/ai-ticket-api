from fastapi import FastAPI
from pydantic import BaseModel
from vaderSentiment.vaderSentiment import SentimentIntensityAnalyzer

app = FastAPI()
analyzer = SentimentIntensityAnalyzer()

class TicketInput(BaseModel):
    text: str

@app.get("/")
def home():
    return {"status": "AI Ticket Triage API is live!"}

@app.post("/analyze")
def analyze_ticket(ticket: TicketInput):
    if not ticket.text or ticket.text.strip() == "":
        return {"sentiment": "NEUTRAL", "confidence": 0.0, "priority": "Low"}

    scores = analyzer.polarity_scores(ticket.text)
    compound = scores["compound"]

    if compound <= -0.05:
        label = "NEGATIVE"
        confidence = round(abs(compound) * 100, 2)
    elif compound >= 0.05:
        label = "POSITIVE"
        confidence = round(compound * 100, 2)
    else:
        label = "NEUTRAL"
        confidence = round((1 - abs(compound)) * 100, 2)

    priority = "High" if (label == "NEGATIVE" and confidence > 50.0) else "Medium"

    return {
        "sentiment": label,
        "confidence": confidence,
        "priority": priority
    }
