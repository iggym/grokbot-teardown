# Grok Bot Security Teardown — Ground-Truth Content Data

Last updated: December 29, 2026. Source: SpaceXSI Grok Bot documentation and December 2026 security specifications.

## 1. Security, Isolation & Blast Radius
- **Trust Boundary & Credentials:** Four trust boundaries: user device, SpaceXSI servers (agent harness outside the VM), Bot's cloud computer, and external services. For **MCP connectors** (Gmail, GitHub, Slack), SpaceXSI servers inject OAuth tokens out-of-band so raw tokens never enter the VM. For **browser sessions and CLI credentials**, secrets live directly on the VM's durable storage.
- **Multi-Bot VM Isolation:** Separate Bots per user are a UX abstraction, not a security boundary. Each member gets one dedicated Firecracker microVM; all Bots on that account share the same filesystem, browser sessions, cookies, and CLI credentials (each Bot gets its own screen). One member cannot reach another member's microVM. **Team Bots** in shared Slack channels or group chats share one dedicated team computer.
- **Egress Filtering & Covert Exfiltration:** Default plans grant unrestricted outbound internet access from the VM. **Enterprise plans** offer Network Controls (domain allowlists) plus custom TLS-inspecting proxies or networking clients (e.g., Tailscale) via Team Setup Scripts. Public docs do not specify native eBPF or L7 inspection against bodiless `GET`/`HEAD`/`OPTIONS` exfiltration, DNS tunneling, or query-parameter leakage to allowlisted domains.
- **CAPTCHAs, MFA & Payment Walls:** Uses human-in-the-loop live computer takeover. Passwords, 2FA codes, CAPTCHAs, and sensitive confirmations stay under human control rather than encouraging raw password storage inside the VM.

## 2. Autonomy, Memory & Failure Modes
- **Auditing & Rollback of Memory/Skills:** "Teach a task" drafts a reusable **Skill** (steps, decision rules, output requirements, approval boundaries) for review before scheduling. However, **persistent memory is a black box** stored on SpaceXSI servers separate from the VM; third-party teardowns note no native UI to inspect, diff, version-control, correct, or export retained memory.
- **Preventing 3:00 AM Compounding Loops:** Unattended **Routines** run on schedules or events (e.g., Cursor events). Public docs do not publish hard per-routine step counters or automatic circuit-breaker thresholds; governance relies on **Enterprise Auto-review**, pre-execution **Inference Hooks** (Allow/Block server verdicts), and defaulting external emails to drafts.
- **Drafting vs. Committing (Approval Gates):** Approval gates are configurable for sending messages, publishing, deleting data, purchasing, or modifying production systems; unattended emails wait as drafts. Enterprise admins can lock MCP connectors to **read-only** and enforce Auto-review server-side. Direct **browser actions** bypass MCP and rely more on harness/model compliance unless paired with an external proxy.
- **Multi-Party State & Indirect Prompt Injection:** Public docs do not specify a deterministic data-vs-instruction tagger at the model context layer. Mitigations rely on Enterprise pre-execution Inference Hooks (`Enforce Verdicts`), read-only MCP scoping, and external MCP Firewalls/Gateways.

## 3. Platform Friction & Unit Economics
- **Merchant & Platform Pushback:** Docs advise using structured MCP connectors or APIs whenever available rather than browser automation. The cloud browser is a fallback for legacy/internal tools without APIs, falling back to human takeover on CAPTCHAs or checkout walls.
- **Liability for Unauthorized Transactions:** SpaceXSI places responsibility on human approval gates, least-privilege accounts, and dedicated logins. There is no published merchant-style purchase protection or chargeback guarantee for autonomous Bot errors.
- **Compute/API Unit Economics:** Dedicated Firecracker microVMs with durable storage are not offered as an unrestricted free-tier consumer VM. Access is gated behind **SuperGrok Heavy**, **Cursor Ultra**, and **Teams/Enterprise** seats.
- **Context Portability & Lock-In:** Custom MCP servers are open and portable. Retained preferences, cross-session memory, and internal routines live in SpaceXSI's US cloud with no native export format.

## 4. Multi-Agent & Team Dynamics
- **Synchronizing Handoffs:** Two to six Bots can coordinate in a shared group chat on the same underlying filesystem. Public docs do not specify deterministic file locks, distributed mutexes, or atomic CRM commit protocols—coordination relies on conversational turn-passing and human review queues.
- **Workspace Access Scoping:**
  - **Personal Bots:** Execute under the individual owner's identity via **Cursor SSO/SCIM** and server-side personal OAuth tokens.
  - **Team Bots:** Run on a **shared team computer** with team-approved context, tools, and memory rather than dynamically impersonating each message requester's OAuth identity.

## Hardening Checklist Items
1. Lock non-essential MCP connectors to read-only tools on Enterprise plans.
2. Route VM outbound traffic through an Enterprise TLS-inspecting proxy with L7 domain allowlisting.
3. Require human-in-the-loop takeover for all MFA, CAPTCHA, and payment checkout steps.
4. Enable Inference Hooks (`Enforce Verdicts`) before scheduling unattended 24/7 Routines.
5. Separate sensitive personal accounts from accounts running multi-Bot shared-VM workflows.
6. Audit drafted Skills before promotion to scheduled Routines; avoid storing raw credentials in the VM browser.
