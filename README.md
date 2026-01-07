---
title: UAARN + AI Career Mentor API
emoji: 🤖
colorFrom: purple
colorTo: yellow
sdk: docker
pinned: false
license: mit
---

# UAARN + AI Career Mentor API

This is a FastAPI backend application that provides AI-powered career mentoring services, including:

- Career chat with AI mentor
- CV analysis and feedback
- Text-to-speech conversion
- Content summarization
- Quiz generation

## API Endpoints

- `POST /careerapi/chat` - Chat with the AI career mentor
- `POST /careerapi/upload-cv` - Upload and analyze a CV
- `POST /careerapi/tts` - Convert text to speech
- `POST /careerapi/download/txt` - Download text as TXT
- `POST /careerapi/download/pdf` - Download text as PDF
- `GET /` - Root endpoint

## Environment Variables

You'll need to set the following environment variable:

- `OPENROUTER_API_KEY` - Your OpenRouter API key

## Usage

The API is ready to use. Simply call the endpoints with the appropriate request body.

## License

MIT

## About

This backend powers the UAARN platform's AI features, providing personalized career guidance to students and young professionals. The AI mentor helps with career selection, skill development, roadmap creation, CV writing, interview preparation, and freelancing opportunities.

## Technologies Used

- FastAPI
- OpenAI GPT-3.5-turbo
- Langdetect
- OpenAI Agents
- uvicorn