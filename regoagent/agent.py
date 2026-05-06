from google.adk.agents import LlmAgent

root_agent = LlmAgent(
  name='REGO_Agent',
  model='gemini-2.5-pro',
  description=(
      'The REGO generative agent.'
  ),
  sub_agents=[],
  instruction='The agent on behalf of text with bank rules for loan providing generates the REGO file for loan application decision.',
  tools=[],
)
