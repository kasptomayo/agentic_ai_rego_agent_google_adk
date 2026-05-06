# REGO Agent

A Google ADK LLM agent that converts text-based policy content into a Rego policy file.

## Overview

This repository contains a Google ADK agent implementation for generating Open Policy Agent (OPA) Rego code from text descriptions of policy rules and loan decision logic.

The core agent is defined in `regoagent/agent.py` and uses Gemini as the underlying model.

## Project Structure

- `regoagent/agent.py` - main LLM agent definition
- `regoagent/requirements.txt` - Python dependencies for the ADK package
- `deploy.bat` - deploys the agent to Cloud Run using ADK
- `test_deployment.bat` - sample API calls to verify the deployed service

## Agent Behavior

The agent is configured as an `LlmAgent` with the name `REGO_Agent` and description:

> "The agent on behalf of text with bank rules for loan providing generates the REGO file for loan application decision."

It is intended to accept text policies or rule descriptions and output corresponding Rego code.

## Setup

1. Install the ADK local dependencies:

```powershell
cd regoagent
pip install -r requirements.txt
```

2. Ensure you have authenticated with Google Cloud and configured your environment for ADK deployment.

## Deployment

To deploy the agent to Cloud Run, run:

```powershell
deploy.bat
```

This script uses the configured project `workagent-489314`, region `us-west1`, and service name `regoagent`.

## Test Deployment

To validate the deployed service, use the sample commands in `test_deployment.bat`.

The file includes:

- a GET request to list apps
- a POST request to create a session
- a POST request to run the agent with SSE streaming disabled

## Notes

- The agent currently has no sub-agents or external tools configured.
- Customize `regoagent/agent.py` to update the instruction, model, or integrate additional tools.


