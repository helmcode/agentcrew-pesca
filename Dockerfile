FROM ghcr.io/helmcode/agent_crew_agent:latest

USER root

RUN npm install -g @anthropic-ai/claude-code@2.1.90

# Copy custom sidecar binary (download from AgentCrew releases)
COPY sidecar-amd64 /usr/local/bin/agent-sidecar
RUN chmod +x /usr/local/bin/agent-sidecar

RUN chmod 777 /home/agentcrew

RUN sed -i '/^agentcrew:x:0:0/d' /etc/passwd && \
    sed -i 's/^root:/root_disabled:/' /etc/passwd
