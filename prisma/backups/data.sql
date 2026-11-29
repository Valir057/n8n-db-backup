SET session_replication_role = replica;

--
-- PostgreSQL database dump
--

-- \restrict EgfYoqrhGcEkAlLrzTbd5p398jF6nBAcZiRmIhD0V7RcfPqL1Es3scHeqlKlvbk

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.12

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."audit_log_entries" ("instance_id", "id", "payload", "created_at", "ip_address") FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."custom_oauth_providers" ("id", "provider_type", "identifier", "name", "client_id", "client_secret", "acceptable_client_ids", "scopes", "pkce_enabled", "attribute_mapping", "authorization_params", "enabled", "email_optional", "issuer", "discovery_url", "skip_nonce_check", "cached_discovery", "discovery_cached_at", "authorization_url", "token_url", "userinfo_url", "jwks_uri", "created_at", "updated_at", "custom_claims_allowlist", "client_auth_method", "client_assertion_audience") FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."flow_state" ("id", "user_id", "auth_code", "code_challenge_method", "code_challenge", "provider_type", "provider_access_token", "provider_refresh_token", "created_at", "updated_at", "authentication_method", "auth_code_issued_at", "invite_token", "referrer", "oauth_client_state_id", "linking_target_id", "email_optional") FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."users" ("instance_id", "id", "aud", "role", "email", "encrypted_password", "email_confirmed_at", "invited_at", "confirmation_token", "confirmation_sent_at", "recovery_token", "recovery_sent_at", "email_change_token_new", "email_change", "email_change_sent_at", "last_sign_in_at", "raw_app_meta_data", "raw_user_meta_data", "is_super_admin", "created_at", "updated_at", "phone", "phone_confirmed_at", "phone_change", "phone_change_token", "phone_change_sent_at", "email_change_token_current", "email_change_confirm_status", "banned_until", "reauthentication_token", "reauthentication_sent_at", "is_sso_user", "deleted_at", "is_anonymous") FROM stdin;
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."identities" ("provider_id", "user_id", "identity_data", "provider", "last_sign_in_at", "created_at", "updated_at", "id") FROM stdin;
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."instances" ("id", "uuid", "raw_base_config", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_clients" ("id", "client_secret_hash", "registration_type", "redirect_uris", "grant_types", "client_name", "client_uri", "logo_uri", "created_at", "updated_at", "deleted_at", "client_type", "token_endpoint_auth_method") FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sessions" ("id", "user_id", "created_at", "updated_at", "factor_id", "aal", "not_after", "refreshed_at", "user_agent", "ip", "tag", "oauth_client_id", "refresh_token_hmac_key", "refresh_token_counter", "scopes") FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_amr_claims" ("session_id", "created_at", "updated_at", "authentication_method", "id") FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_factors" ("id", "user_id", "friendly_name", "factor_type", "status", "created_at", "updated_at", "secret", "phone", "last_challenged_at", "web_authn_credential", "web_authn_aaguid", "last_webauthn_challenge_data") FROM stdin;
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_challenges" ("id", "factor_id", "created_at", "verified_at", "ip_address", "otp_code", "web_authn_session_data") FROM stdin;
\.


--
-- Data for Name: mfa_recovery_code_sets; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_recovery_code_sets" ("id", "user_id", "mfa_factor_id", "failed_verification_count", "verification_locked_until", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: mfa_recovery_codes; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_recovery_codes" ("id", "mfa_recovery_code_set_id", "code_hash", "consumed_at", "created_at") FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_authorizations" ("id", "authorization_id", "client_id", "user_id", "redirect_uri", "scope", "state", "resource", "code_challenge", "code_challenge_method", "response_type", "status", "authorization_code", "created_at", "expires_at", "approved_at", "nonce") FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_client_states" ("id", "provider_type", "code_verifier", "created_at") FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_consents" ("id", "user_id", "client_id", "scopes", "granted_at", "revoked_at") FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."one_time_tokens" ("id", "user_id", "token_type", "token_hash", "relates_to", "created_at", "updated_at", "expires_at", "link_token_hash") FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."refresh_tokens" ("instance_id", "id", "token", "user_id", "revoked", "created_at", "updated_at", "parent", "session_id") FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_providers" ("id", "resource_id", "created_at", "updated_at", "disabled") FROM stdin;
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_providers" ("id", "sso_provider_id", "entity_id", "metadata_xml", "metadata_url", "attribute_mapping", "created_at", "updated_at", "name_id_format", "dedicated_scope") FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_relay_states" ("id", "sso_provider_id", "request_id", "for_email", "redirect_to", "created_at", "updated_at", "flow_state_id") FROM stdin;
\.


--
-- Data for Name: scim_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."scim_tokens" ("id", "sso_provider_id", "token_hash", "prefix", "created_at", "expires_at", "revoked_at", "last_used_at") FROM stdin;
\.


--
-- Data for Name: scim_users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."scim_users" ("id", "sso_provider_id", "user_id", "resource", "created_at", "updated_at", "deleted_at") FROM stdin;
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_domains" ("id", "sso_provider_id", "domain", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."webauthn_challenges" ("id", "user_id", "challenge_type", "session_data", "created_at", "expires_at") FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."webauthn_credentials" ("id", "user_id", "credential_id", "public_key", "attestation_type", "aaguid", "sign_count", "transports", "backup_eligible", "backed_up", "friendly_name", "created_at", "updated_at", "last_used_at") FROM stdin;
\.


--
-- Data for Name: role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."role" ("slug", "displayName", "description", "roleType", "systemRole", "createdAt", "updatedAt") FROM stdin;
global:chatUser	Chat User	Chat User	global	t	2026-06-07 03:45:59.462+00	2026-06-07 03:45:59.462+00
global:owner	Owner	Owner	global	t	2026-06-07 03:43:59.958+00	2026-06-07 03:46:01.92+00
global:admin	Admin	Admin	global	t	2026-06-07 03:43:59.958+00	2026-06-07 03:46:01.921+00
global:member	Member	Member	global	t	2026-06-07 03:43:59.958+00	2026-06-07 03:46:01.921+00
project:admin	Project Admin	Full control of settings, members, workflows, credentials and executions	project	t	2026-06-07 03:43:59.958+00	2026-06-07 03:46:03.22+00
project:personalOwner	Project Owner	Project Owner	project	t	2026-06-07 03:43:59.958+00	2026-06-07 03:46:03.221+00
project:editor	Project Editor	Create, edit, and delete workflows, credentials, and executions	project	t	2026-06-07 03:43:59.958+00	2026-06-07 03:46:03.221+00
project:viewer	Project Viewer	Read-only access to workflows, credentials, and executions	project	t	2026-06-07 03:43:59.958+00	2026-06-07 03:46:03.221+00
project:chatUser	Project Chat User	Chat-only access to chatting with workflows that have n8n Chat enabled	project	t	2026-06-07 03:43:59.958+00	2026-06-07 03:46:03.221+00
credential:owner	Credential Owner	Credential Owner	credential	t	2026-06-07 03:45:59.462+00	2026-06-07 03:45:59.462+00
credential:user	Credential User	Credential User	credential	t	2026-06-07 03:45:59.462+00	2026-06-07 03:45:59.462+00
workflow:owner	Workflow Owner	Workflow Owner	workflow	t	2026-06-07 03:45:59.462+00	2026-06-07 03:45:59.462+00
workflow:editor	Workflow Editor	Workflow Editor	workflow	t	2026-06-07 03:45:59.462+00	2026-06-07 03:45:59.462+00
secretsProviderConnection:owner	Secrets Provider Connection Owner	Full control of secrets provider connection settings and secrets	secretsProviderConnection	t	2026-06-07 03:45:59.462+00	2026-06-07 03:45:59.462+00
secretsProviderConnection:user	Secrets Provider Connection User	Read-only access to use secrets from the connection	secretsProviderConnection	t	2026-06-07 03:45:59.462+00	2026-06-07 03:45:59.462+00
\.


--
-- Data for Name: user; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."user" ("id", "email", "firstName", "lastName", "password", "personalizationAnswers", "createdAt", "updatedAt", "settings", "disabled", "mfaEnabled", "mfaSecret", "mfaRecoveryCodes", "lastActiveAt", "roleSlug") FROM stdin;
2cc0625e-a1ad-4768-918c-750c9e2de5f4	jamessairusalegarbes057@gmail.com	James Sairus	Alegarbes	$2a$10$caJRtaAnoHtfEjuhq/JfsuCKpF.f6j7zEVNbZm48rV2UgOXJ/l1fy	{"version":"v4","personalization_survey_submitted_at":"2026-06-07T03:39:12.655Z","personalization_survey_n8n_version":"1.83.2","companySize":"<20","companyType":"saas","role":"customer-support","reportedSource":"friend"}	2026-06-07 03:35:21.576+00	2026-07-05 06:36:29.866+00	{"userActivated": false}	f	f	\N	\N	2026-07-05	global:owner
\.


--
-- Data for Name: project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."project" ("id", "name", "type", "createdAt", "updatedAt", "icon", "description", "creatorId", "customTelemetryTags") FROM stdin;
8Fybg8ceT48vNqp5	James Sairus Alegarbes <jamessairusalegarbes057@gmail.com>	personal	2026-06-07 03:36:11.168+00	2026-06-07 03:38:42.606+00	\N	\N	2cc0625e-a1ad-4768-918c-750c9e2de5f4	[]
\.


--
-- Data for Name: agents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agents" ("id", "name", "description", "projectId", "integrations", "schema", "tools", "skills", "versionId", "createdAt", "updatedAt", "activeVersionId") FROM stdin;
\.


--
-- Data for Name: agent_checkpoints; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agent_checkpoints" ("runId", "agentId", "state", "expired", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agent_history" ("versionId", "agentId", "schema", "tools", "skills", "publishedById", "author", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_execution_threads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agent_execution_threads" ("id", "agentId", "agentName", "projectId", "sessionNumber", "totalPromptTokens", "totalCompletionTokens", "totalCost", "totalDuration", "title", "emoji", "createdAt", "updatedAt", "taskId", "taskVersionId") FROM stdin;
\.


--
-- Data for Name: agent_execution; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agent_execution" ("id", "threadId", "status", "startedAt", "stoppedAt", "duration", "userMessage", "assistantResponse", "model", "promptTokens", "completionTokens", "totalTokens", "cost", "toolCalls", "timeline", "error", "hitlStatus", "source", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_files; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agent_files" ("id", "agentId", "binaryDataId", "fileName", "mimeType", "fileSizeBytes", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_task_definition; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agent_task_definition" ("id", "agentId", "name", "objective", "cronExpression", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_task_run_lock; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agent_task_run_lock" ("agentId", "taskId", "holderId", "heldUntil", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_task_snapshot; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agent_task_snapshot" ("versionId", "taskId", "enabled", "name", "objective", "cronExpression", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_resources; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agents_resources" ("id", "metadata", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_memory_entries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agents_memory_entries" ("id", "agentId", "resourceId", "content", "contentHash", "status", "supersededBy", "embeddingModel", "embedding", "metadata", "lastSeenAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_threads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agents_threads" ("id", "resourceId", "title", "metadata", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_memory_entry_cursors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agents_memory_entry_cursors" ("agentId", "observationScopeId", "lastIndexedObservationId", "lastIndexedObservationCreatedAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_memory_entry_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agents_memory_entry_locks" ("agentId", "resourceId", "holderId", "heldUntil", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_observations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agents_observations" ("id", "agentId", "observationScopeId", "marker", "text", "parentId", "tokenCount", "status", "supersededBy", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_memory_entry_sources; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agents_memory_entry_sources" ("id", "agentId", "memoryEntryId", "observationId", "threadId", "evidenceHash", "evidenceText", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_messages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agents_messages" ("id", "threadId", "resourceId", "role", "type", "content", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_observation_cursors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agents_observation_cursors" ("agentId", "observationScopeId", "lastObservedMessageId", "lastObservedAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_observation_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."agents_observation_locks" ("agentId", "observationScopeId", "taskKind", "holderId", "heldUntil", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: folder; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."folder" ("id", "name", "parentFolderId", "projectId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_threads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_threads" ("id", "resourceId", "title", "metadata", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: workflow_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_entity" ("name", "active", "nodes", "connections", "createdAt", "updatedAt", "settings", "staticData", "pinData", "versionId", "triggerCount", "id", "meta", "parentFolderId", "isArchived", "versionCounter", "description", "activeVersionId", "nodeGroups", "sourceWorkflowId") FROM stdin;
Automated Booking Appointment	f	[{"parameters":{"documentId":{"__rl":true,"value":"1Dqae8bItRNf48kWj7ZpR8YRy-IGttra5AwiiL7qRDu8","mode":"list","cachedResultName":"Patient form","cachedResultUrl":"https://docs.google.com/spreadsheets/d/1Dqae8bItRNf48kWj7ZpR8YRy-IGttra5AwiiL7qRDu8/edit?usp=drivesdk"},"sheetName":{"__rl":true,"value":"gid=0","mode":"list","cachedResultName":"Sheet1","cachedResultUrl":"https://docs.google.com/spreadsheets/d/1Dqae8bItRNf48kWj7ZpR8YRy-IGttra5AwiiL7qRDu8/edit#gid=0"},"filtersUI":{"values":[]},"options":{"returnFirstMatch":false}},"type":"n8n-nodes-base.googleSheets","typeVersion":4.7,"position":[176,0],"id":"d5222e1a-fa25-487e-86f0-4381fae2071b","name":"save raw submission","alwaysOutputData":false,"credentials":{"googleSheetsOAuth2Api":{"id":"elo2eQjxr4P3U0bF","name":"Google Sheets account"}}},{"parameters":{"jsCode":"// 1. Safely pull the Jotform data from your original Webhook trigger node\\nconst webhookItem = $('Booking Form').item;\\nconst prettyString = webhookItem.json.body.pretty || \\"\\";\\n\\n// 2. Extract fields from the Jotform string using precise regex\\nconst nameMatch = prettyString.match(/Full Name:(.*?), Age:/);\\nconst ageMatch = prettyString.match(/Age:(.*?), Gender:/);\\nconst genderMatch = prettyString.match(/Gender:(.*?), Phone Number:/);\\nconst phoneMatch = prettyString.match(/Phone Number:(.*?), Gmail Address:/);\\nconst emailMatch = prettyString.match(/Gmail Address:(.*?), Book Appointment:/);\\nconst appointmentMatch = prettyString.match(/Book Appointment:(.*)$/);\\n\\n// --- The Fixed Name Logic ---\\nconst rawFullName = nameMatch ? nameMatch[1].trim() : \\"Unknown\\";\\n\\n// Look inside the text chunk for Jotform's internal sub-splitter (e.g., James Sairus is sent as First and Last)\\n// Jotform usually formats the name string as \\"Firstname Lastname\\" inside pretty, but if they input multiple names,\\n// let's use a smarter boundary rule or read the raw split.\\nlet firstName = rawFullName;\\nlet lastName = \\"\\";\\n\\nconst lastSpaceIndex = rawFullName.lastIndexOf(\\" \\");\\nif (lastSpaceIndex !== -1) {\\n  firstName = rawFullName.substring(0, lastSpaceIndex).trim();\\n  lastName = rawFullName.substring(lastSpaceIndex).trim();\\n}\\n\\n// If Jotform passes it with a comma format natively in rawRequest, we can fallback, \\n// but splitting at the LAST space ensures \\"First Second\\" stays together, and \\"Third\\" becomes the Last Name.\\n// -----------------------------\\n\\nconst appointmentDateStr = appointmentMatch ? appointmentMatch[1].trim() : \\"\\";\\n\\n// 3. Craft your custom prompt for the Groq Llama node coming up next\\nconst aiPrompt = `Write a short, warm, professional confirmation message for ${rawFullName} who requested a dental appointment at ${appointmentDateStr}. Mention that their appointment is currently pending confirmation from our team. Keep it under 3 sentences. the sincerely yours is the name of the clinic which is Dental Clinic`;\\n\\n// 4. Send the structured data downstream to the Append Row node\\nreturn [\\n  {\\n    json: {\\n      firstName,\\n      lastName,\\n      fullName: rawFullName,\\n      age: ageMatch ? ageMatch[1].trim() : \\"\\",\\n      gender: genderMatch ? genderMatch[1].trim() : \\"\\",\\n      phone: phoneMatch ? phoneMatch[1].trim() : \\"\\",\\n      email: emailMatch ? emailMatch[1].trim() : \\"\\",\\n      appointmentDate: appointmentDateStr,\\n      status: \\"Pending Approval\\",\\n      llamaPrompt: aiPrompt\\n    }\\n  }\\n];"},"type":"n8n-nodes-base.code","typeVersion":2,"position":[336,0],"id":"4e55738e-7c87-45ff-a4ba-ef052e2031d4","name":"change status to pending"},{"parameters":{"operation":"append","documentId":{"__rl":true,"value":"1Dqae8bItRNf48kWj7ZpR8YRy-IGttra5AwiiL7qRDu8","mode":"list","cachedResultName":"Patient form","cachedResultUrl":"https://docs.google.com/spreadsheets/d/1Dqae8bItRNf48kWj7ZpR8YRy-IGttra5AwiiL7qRDu8/edit?usp=drivesdk"},"sheetName":{"__rl":true,"value":"gid=0","mode":"list","cachedResultName":"Sheet1","cachedResultUrl":"https://docs.google.com/spreadsheets/d/1Dqae8bItRNf48kWj7ZpR8YRy-IGttra5AwiiL7qRDu8/edit#gid=0"},"columns":{"mappingMode":"defineBelow","value":{"First Name":"={{ $json.firstName }}","Last Name":"={{ $json.lastName }}","Age":"={{ $json.age }}","Gender":"={{ $json.gender }}","Phone Number":"={{ $json.phone }}","Email":"={{ $json.email }}","Appointment Date & Time":"={{ $json.appointmentDate }}","Status":"={{ $json.status }}"},"matchingColumns":[],"schema":[{"id":"First Name","displayName":"First Name","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Last Name","displayName":"Last Name","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Age","displayName":"Age","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Gender","displayName":"Gender","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Phone Number","displayName":"Phone Number","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Email","displayName":"Email","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Appointment Date & Time","displayName":"Appointment Date & Time","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Status","displayName":"Status","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true}],"attemptToConvertTypes":false,"convertFieldsToString":false},"options":{}},"type":"n8n-nodes-base.googleSheets","typeVersion":4.7,"position":[496,0],"id":"49759ade-221a-4ac2-86bc-bbced2dc97b2","name":"booking pendings","credentials":{"googleSheetsOAuth2Api":{"id":"elo2eQjxr4P3U0bF","name":"Google Sheets account"}}},{"parameters":{"httpMethod":"POST","path":"f22d46a8-1f5c-45cd-ac06-11739001ff3f","options":{}},"type":"n8n-nodes-base.webhook","typeVersion":2.1,"position":[0,0],"id":"d7bd9fb5-6b40-4e94-8531-041b5ece0e0c","name":"Booking Form","webhookId":"f22d46a8-1f5c-45cd-ac06-11739001ff3f","alwaysOutputData":false},{"parameters":{"sendTo":"={{ $('booking pendings').item.json.Email }}","subject":"Dental Appointment Received!","message":"={{ $json.choices[0].message.content }}","options":{"appendAttribution":true}},"type":"n8n-nodes-base.gmail","typeVersion":2.2,"position":[832,0],"id":"2678d16d-7a78-43b5-b460-26abc4303f65","name":"Send to Patient","webhookId":"c1e4b3e2-9093-4466-8e3d-e6ffcbd6aae2","credentials":{"gmailOAuth2":{"id":"9Qx0CIRLtjpjldsO","name":"Gmail account"}}},{"parameters":{"options":{}},"type":"n8n-nodes-base.gmail","typeVersion":2.2,"position":[992,0],"id":"e502ff93-e805-4d78-8a5a-94a1d3ff157a","name":"Send to Doctor for approval","webhookId":"3fa81423-77d6-4b46-995e-90e45f6117b9","credentials":{"gmailOAuth2":{"id":"9Qx0CIRLtjpjldsO","name":"Gmail account"}}},{"parameters":{"method":"POST","url":"https://api.groq.com/openai/v1/chat/completions","authentication":"genericCredentialType","genericAuthType":"httpHeaderAuth","sendBody":true,"specifyBody":"json","jsonBody":"={\\n  \\"model\\": \\"llama-3.1-8b-instant\\",\\n  \\"messages\\": [\\n    {\\n      \\"role\\": \\"user\\",\\n      \\"content\\": \\"{{ $('change status to pending').item.json.llamaPrompt }}\\"\\n    }\\n  ]\\n}","options":{}},"type":"n8n-nodes-base.httpRequest","typeVersion":4.4,"position":[656,0],"id":"c4cca278-d0d8-4292-be26-83f8b1227575","name":"groq Prompt","credentials":{"httpHeaderAuth":{"id":"J1PWvKX9zqRVAbHp","name":"Header Auth account"}}}]	{"save raw submission":{"main":[[{"node":"change status to pending","type":"main","index":0}]]},"change status to pending":{"main":[[{"node":"booking pendings","type":"main","index":0}]]},"booking pendings":{"main":[[{"node":"groq Prompt","type":"main","index":0}]]},"Booking Form":{"main":[[{"node":"save raw submission","type":"main","index":0}]]},"Send to Patient":{"main":[[{"node":"Send to Doctor for approval","type":"main","index":0}]]},"groq Prompt":{"main":[[{"node":"Send to Patient","type":"main","index":0}]]}}	2026-06-07 05:19:12.407+00	2026-07-05 11:13:32.569+00	{"executionOrder":"v1","binaryMode":"separate","availableInMCP":false}	\N	{}	15394333-7683-4cee-9f34-d9348d0b151d	0	EIrYIju8zyVjusBb	{"templateCredsSetupCompleted":true}	\N	f	218	\N	\N	[]	\N
\.


--
-- Data for Name: ai_builder_temporary_workflow; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."ai_builder_temporary_workflow" ("workflowId", "threadId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: annotation_tag_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."annotation_tag_entity" ("id", "name", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: auth_identity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."auth_identity" ("userId", "providerId", "providerType", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: auth_provider_sync_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."auth_provider_sync_history" ("id", "providerType", "runMode", "status", "startedAt", "endedAt", "scanned", "created", "updated", "disabled", "error") FROM stdin;
\.


--
-- Data for Name: binary_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."binary_data" ("fileId", "sourceType", "sourceId", "data", "mimeType", "fileName", "fileSize", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: dynamic_credential_resolver; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."dynamic_credential_resolver" ("id", "name", "type", "config", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: credentials_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."credentials_entity" ("name", "data", "type", "createdAt", "updatedAt", "id", "isManaged", "isGlobal", "isResolvable", "resolvableAllowFallback", "resolverId") FROM stdin;
Google Sheets account	U2FsdGVkX1+vL/4CSKupcwERR5GFxb72Kbbw18rk2EhBFjI6hDnKRB8A3ZJw97yV7sd9SzAxaxqhp2Nnstov2Ul5xe4BcUMa5QtAGLNrpWhBoRJGFfdxFmNkihyB1R9Nc68hWH/088RdZn7JxLIkuIxZbeYbtNBQvB1ii8rccwhHGhcMpSWgZBCiESkZFvGQT1iEJRgbZVU3Z/XOoUgb8tUsqu9qVIpFIv6UdrSVls5mvNLdELzrWXY3gMKyKn3HpbOO8n7wmFmAxF7OdOQPAgdiSrRxjQ6UYV0zAHqJi02H2waXdEF/4MOqMJTzyALBuyqpZUuFYe/B9cjWfKfm99Q9lGo4OB+2/oyYuWP/MX4/ufefGihaesbekIrQOCZmYyo1ClcJq4GvMNV4qO3bMDeqcML8/4YKfteutRFx363DsoV5Z8RSIgJ/eYGR+500SMsEJY8w8q9l9lmMW3AlS81LK47rqZzJajKHmMuRD3gMIVchGXQYjEO8G/hA/JNAR8kBGBL2a4PRVmHsAlhJckDSyujzakqCpK8v72r0cMrVxlWJ439hYKyebkg2lJ8QRhL8V6VQUl7PhKOByISXyF9+sWUONVPdsYewo2GTCuW6ffu98egu6fExl1laK3irMI4TMtHB70PL4A6yS6ux/o5lc7MqO/SxR9TuyjIiy+8U4fg8DNXDMa7zWxVtcfpssSltEcPZUCiHc6gwmTGweKXqpL8ZZT7jgBbucL/+1KGo/Isjs/5cAGWl8r/AJoQNWr9qR5859iBoX/CzIr4eS6QOm6jVZF8KWnzSV4j5b2aoVpvVkeaz1mWwU7OZVeg8Bd4LtO60dG16ybJtBZ7e6Q2fl9RLYdbWkw+o45kL3zOfifIkIeECLe+48QXfegEFO5e0eqCztHMO/r0IyIF1eEvvFToS2rHj85d+z3phD7JjR6zlHydpxZfWijg62oonlAS4EliawhDkPQU1E8zmuqj+eZ6Z/PIuNgjgWvk1t33krMk5ss/jTyES1N4mJakHzAnqI7BU9eobiIeTa4VDfPDIJNfV/Ss5Z2va9e8E1bK0EBG2iznCxad0bDi2Z3ndYTkI1orL/p+kdvT8Tq0HI/FvRVy7vGWU/MFqAaxdQd5/0czCP055+xYhE0EdTJy9iiJeJ4ujHPOGjZDGDy45oN+S+kbh/4kyFt8focJWsJI4+rFRNZqIPcXEEmxX58ZI3bPs+0vr9iKODbnPXk2h4EFmyIsAvlEK8Xm9o/9xpPH6lLu5+bppdetVtsbcjZLaTCg22SFbI0XLEnkokpjmbek1WZbl9O0tLO13+F7KPk8Edp12z3xWVOygRLtsauyK	googleSheetsOAuth2Api	2026-06-07 11:48:08.683+00	2026-07-05 10:43:47.347+00	elo2eQjxr4P3U0bF	f	f	f	f	\N
Google Drive auth	U2FsdGVkX1/ppQ4WlJnpTO1NUYJwGFCiuH1jSW+quM23y0OKyqfyBYzX8GlizBLHdg17C/WGpqbUYcKXMV6oCs9mxNuWi+cls2z0XiWbwja3zdWuYDqYpuAH35TJymjJIY7V4wcvCSvnap1IcHJGPdffufiB4Q00vNSgb625u6T93iu370elm/GziuSOePKOsmeomaP2bOSmgYBQIOpf3kY3uKvLuI95LKJ8lujHkRb1XwzRLZIVsFw7z6kb0+sqksEYNbggzh5merBhZHL/WRGmshqHkXa+H6YzggBuM0XoRkX4P76VhoDrf+DDlu1trN/M/UJr9EH21qagJzZ74B61c3VbSyRQWju+qO5dppkKwX5G6yndOcubsrMVE6hZ/IxVE2olRs/Rc2C3crH44x61YRM+phEE8XBNA+h7Ho/bNXrpSCm3uXqDTrGWwBH6Ekb2vm8GJEUPP97Ixg/Ge57Bq+IEXfu9fFYOKjamvOwciBpHfAcgBJJIEtNlRCvqxAWTrlzm8Fd7SwByAMgE8j5McPxLzR85Lbvh4KeEmkUd9K5HRxOjJWKr9731gT2d684+oNYa6D1effEQwhFlVR1BQBaqJEJV2K4h7ciz2WX1z+l2A5u4JpCdFWJa1rHqe3SGkss7qGD68pGWSlsKvqlBzXLyPkpZwKPSNV+kvP8YVgWUPw3o+yd3XfXAiv3xudi26ruYLYmxWCqX0FTze3ltzFZZJVTfK/rwQxfDLvnPyhMqC7p9lqyDpe/aQhv9ySHjfhU1C9n6rUqtE6II9wqweUi2iRfS/qYWnk7tq0VbWzsAejOvNr73X22pjsCQ2I217k7HEoRuE3cWz37sHxtaSSEQWKdkX4v7/m5JZpvjYhiBmZPWXYZXIfhcDnivVkea1/mo09oKoBInrugzCgVQOqamoViJXit+K++Cn6YdXYKT+jyPc/aLsJ8eQQn5wPOTIb+LCsuMebfOvlzyvMl7Hu2CYXsM7bYRSmgpsUJnBfskbNfF2McUUIm/RUOw+4rcX4VeQ0IMIWtdBrCQWMT2qLgviaaAx/0vZtahwPPLNvBUe2amcu6kGoclf602WUh6LmmJuJ+u/7RKc1VK7jQuo1CTtHIu8Pm/hEu2nb4r3aOs5OP9vuZdcJl5uRpy0xRp+0aLvAzPSVr2EIoDN7dm0DTKNbgJtMRtBGEdSrmcbyzFWPSEUL1oVNfs7FidLbaJogCn1Hfbi4dOyOHWzxZKZas72SLSJA1mStzocOmk9t8OQL/AePkRdUyEFNnwoHZKbRx7OFxGY8vt8XYBnJpMjbPOyhh/Gu+/yO3Y35099wDK5iddxnBn2aEe67nK	googleDriveOAuth2Api	2026-06-07 11:52:56.049+00	2026-06-07 11:53:37.062+00	uAkEs9yTUzBlu1QW	f	f	f	f	\N
Google Docs auth	U2FsdGVkX18ma/grEk3f8KNrMs/zWLeR+UoBLqeWhhaDH11/S9R8E7dwn+RQYHT2O2Dl8n0em1k9KspuWZO1awKsDXUkpCDtBgl+UFWDbe/Ue2RN5hQvtp3tDjTT936JpCt6fpiegd2xPhKac5KBO1gcr6xPx1qggrp9iACRjzdi3bNVQ4kad5Nrgchsk1mZxRwlBRmEXW6PgcfpwsszhJWH6B0iVaat+AOhI2sGJNi4QjLCsgT7JMeBXP/enqJFHS/Hl5+wdNEIORhYkU/v9tbZlKWMwzNE6rMqyhU/kN5601lWGip3lAjNLPwIjQs+ZV8aklNYPsm+frW3esbxHEFn92BMZcuiSfvmT0IExlcGhP8/J1v1hupuAG+avIq4TwxNjhvJb/A7zkN0G9ed+B4QAF8Yd9PNCwsD1J/bG06w+DfxTy0HAw9N9wVTnUi/XHy3D8l/vR/GpeDN2AjkUWevIw0ACrqooGOWHtysmGFcFhW1oL09u7vG0mj0J46p3k3cURASRD+qGu0AhuG4rwVnhc/S1Q4onbS5165S7CzeVBAtGUkH6BCK/+upPa0n0WGY0epQuY9+SJYVUDSLw7sFPibqhAH9xP3gDpHxvXVr9+P+Pwp+rW+8WvD9jImMINpbn8xYwVMBjjXsIOdKtOhc2bJWQmPDsxh/4fclD8gDEeWHz/Ryp27VKNDFBLwJPwgC44WJ5fFM38nGcUXcMdF2eiSdQYHc2socAgQA+aplG2sy9ZCI/A4tTS0+1xjpT9e2cR0M861fBhJG2NVBnHkGpMXLNMNXP98onfWrWMzGKpD9LjJX16/uOz//1p6ZIspwCE+aW0rWMNukJ2pfwntUK8W79u2f7ysau5weedbxQxU8d+E+UQSQ4a9+ilhgM6LI/xOyM/lI05qgYtbZ/nvkNpie8ZNpbhSu343isdjL3kMVOZ54Bp6PlalKJkSyjx7A2EcGpDqhf97cx/JmBVySe7SfdFjJersi8VhTb3cwWpEdP0WhOgrRGX928e5Wcb7YcS3sXAOOXIdrMUrtqr9x2C8dUNeA8/04NBo/EkupNiETOC4Uv8XrZzteDnjRrVVuHv7r1AoJR8P+oHJGN8+RKbxfvitm7mehrpCYpf+ZNRrHz4YUEPMOBTw+HjSJ0pFlNAZCAU8xnbJ+OnobpjIEsZcWf14+wumdRuU7lgITIkmw0gxpuHU+3mjaojvAQTcd9DIO8Sq1Rjy+j68Oe/yVt6EeowpdFjuM0S3/cnrPJwBZf9w5ybPiiA33AP1rUO4+31x82F1aiHPbsigEqQ==	googleDocsOAuth2Api	2026-06-07 11:54:39.789+00	2026-06-07 11:54:52.98+00	fUECGpLbj1OlPDvm	f	f	f	f	\N
JotForm account 2	U2FsdGVkX18/hhfGDFJWI0L25e0A3OqsME3+Xr3CGbpgzJeuMn5KbC53W4qSEOEejug/Z+dh6Nywg3xOE+cazw==	jotFormApi	2026-07-05 09:31:59.618+00	2026-07-05 09:31:59.471+00	hkKOvXPiF0W8O080	f	f	f	f	\N
Header Auth account	U2FsdGVkX19nEuGGPCy7E9jjEI4cPjCVq+sKV3M8YL44qZPSd0SF4nqN93O0lcMfRdTmopxuaLXpAYCqpaSKVVCPQk5Klhxle4wrnwI3xa/TpfDUdBABjS0ofkjfekoJvJ2pv+KRL4RbgRA1JURouPtty1nRD2nTpH7fGeMvmq0=	httpHeaderAuth	2026-07-05 10:33:22.622+00	2026-07-05 10:33:22.473+00	J1PWvKX9zqRVAbHp	f	f	f	f	\N
Gmail account	U2FsdGVkX1+DvxGL2m65baCj65Nh4QJgBCP2pQ/fbTxykKVstBYdeOi7bBPQbh4XEkpFSnQhqs3iZbTJYZBIL7/kw/DRZBH/JOyH8dkHnl1EKOSExBXfGmkQFrpd8uV3KpJlN0VhbuxO2a8l5Mtj8UawAtvQXfROEQM68LafBJdx1FEzwklUYfeU/q9QNFeb7Zld3AbX3k7EfV/BrJkDFxaT3NjnjOvNxlnVTi8zKBSMoxp3mfP8+gVsUTTpB2+0BZpxgYOmPWHfUa8Y+UQ1T/coFX2e5hkY2AwjU5KqoBeqOn5IZxuLqg2EvfIqkjU2cARXzi8kRhsEIkqDOjG7gnLEyIzeo9xD4WkXlz03KCgt46XtjynzpNhRwSPlvupS7gGcuvP3WvxQvGrOqoWpyirO7nMR0rYbckL49zV4v+2a130pMZQk+M939CuWSjxv+OmaWgLwisxLYJsnXnfk4JASVfujOut03hvRYBVoxA0mqsw80UZGBmIZoAAvtiwGWgzTRKPJgWFdhQ541RmzdKzwWSEg4rHjWSJ5+Y+pNwkiPqLSI/HK/cYRwVquHLtUq1yu604BA+Dj8skcZY425PcCCX2cXzGI2pcGNn58bVxxoyDOEjEhUNyrAmaYO5q36/VOX2dZjeNcbNEra84kJVMwy5VSke/mfi6jqpOUBEmjjnt7NcHod7Jni0g+rVAgtBLDIbPDsu36kar0D18tV7ZZhOlPqbMo6iCyEEiG2NudTWWrVrAdi+0UrLL0S1ouK7RolqiWxbEHoTCdLU5KIOIG7v61khTSr1tWc0Ax41lY6atBx4X/7acK3m8IaTsakHixzwo/6FGcNVjn7WvzZeQzYcXFEzBqTzy4gZCnUJ9YmX5SB42WvufVtTNp2HwR+qTMeHXNScMZqM+No07pP9JRLMsyBPaEgInUG2XvOisORLW115Jcn/i6mBjlQH6HOGF1tT1m2vQ1+i0xKbSUqi11AuuJWbhACHPYI5XGmEeV+GiVm+a8cPlv5aKtd+yos0vq2+NFRvtbfSAn6kzJxs3MWluMT+17r7uA3rbK8OAjIfbkYvyArcUUCFGcJ30GC09x8ATi+oinhcWKE+dSOJeJnWuginl8T6ekSPWuT0Rm9SEJNBxcqPJYpyvClNAIeM5N+3Y3tToGWiKwPPUXL5aVEXtbrfcBQiLIZGJAoCFyS3KP5x9dpnGQnrIauMDIoGamHCxHeItUj3PKT/H+q85LgTfhuHuF+apc7eJDZdT4tqexQ5JKchdf+KgPE6Ij9DonWKS2lZkV4ooaCC5d37Q5JdH1vgtzFb09d+Pwgqeljps234S5/B5jCw1b1h7Y/pPVhUz5c0CL9JVvvKZgheLuQ8Dtq2+onCDm4vpjX8fYxyRh51N9HO9gQM3lDJ+7IZvRrpmPj7KfFhrixslJWlWgEQ9aqKQFnmg1r4mn9wP5OSywY9D+9qtje4QxXTyMF4oPUTM9+t+6Tqvr8u23mx0T/2skCXg96DTYblCf6xfcYYbdr/eAAHN+dW/LyPHXCuxaxQJCX6ZjNPwUozDWJHeyyc81YrjdTwDJ9s3q8EsW9B50i1vEY7zGBr7IH73zhLUj+u0bU4QOeB+oloA96BF3PbyPbu1OmDo+plx8YI4J5xLShUB5d74TY8ioqKu8jTfiq/i1r/vWXayVcwBfKwgSSngA4U//dywii8URpUQJn/aFPJHO4q07SB4G7+Jc0PjXw0ht8A7eKj77EyVVSwxcni90nUKV3/lDXjJeXKY=	gmailOAuth2	2026-06-07 11:43:08.273+00	2026-07-05 11:03:41.057+00	9Qx0CIRLtjpjldsO	f	f	f	f	\N
\.


--
-- Data for Name: chat_hub_agents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."chat_hub_agents" ("id", "name", "description", "systemPrompt", "ownerId", "credentialId", "provider", "model", "createdAt", "updatedAt", "icon", "files", "suggestedPrompts") FROM stdin;
\.


--
-- Data for Name: chat_hub_tools; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."chat_hub_tools" ("id", "name", "type", "typeVersion", "ownerId", "definition", "enabled", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: chat_hub_agent_tools; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."chat_hub_agent_tools" ("agentId", "toolId") FROM stdin;
\.


--
-- Data for Name: chat_hub_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."chat_hub_sessions" ("id", "title", "ownerId", "lastMessageAt", "credentialId", "provider", "model", "workflowId", "createdAt", "updatedAt", "agentId", "agentName", "type") FROM stdin;
\.


--
-- Data for Name: execution_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_entity" ("id", "finished", "mode", "retryOf", "retrySuccessId", "startedAt", "stoppedAt", "waitTill", "status", "workflowId", "deletedAt", "createdAt", "storedAt", "tracingContext", "deduplicationKey") FROM stdin;
\.


--
-- Data for Name: chat_hub_messages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."chat_hub_messages" ("id", "sessionId", "previousMessageId", "revisionOfMessageId", "retryOfMessageId", "type", "name", "content", "provider", "model", "workflowId", "executionId", "createdAt", "updatedAt", "agentId", "status", "attachments") FROM stdin;
\.


--
-- Data for Name: chat_hub_session_tools; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."chat_hub_session_tools" ("sessionId", "toolId") FROM stdin;
\.


--
-- Data for Name: credential_dependency; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."credential_dependency" ("id", "credentialId", "dependencyType", "dependencyId", "createdAt") FROM stdin;
\.


--
-- Data for Name: data_table; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."data_table" ("id", "name", "projectId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: data_table_column; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."data_table_column" ("id", "name", "type", "index", "dataTableId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: deployment_key; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."deployment_key" ("id", "type", "value", "algorithm", "status", "createdAt", "updatedAt") FROM stdin;
4npdPqMhiSVuuUbh	instance.id	062dca712d4eecc19ddc5cb4847937bce6447575ccad809e212e64bf92d22466	\N	active	2026-06-07 03:45:56.662+00	2026-06-07 03:45:56.662+00
Rkr0M85T0x3iYzaP	signing.hmac	f0fcc3bb2b8a167d6906e16f21b52181e028c1da057a540444fc00fe8f589434	\N	active	2026-06-07 03:45:57.361+00	2026-06-07 03:45:57.361+00
WxFSkCus1DRiBvZf	signing.jwt	0530d8dff65202b6d2c9c824dfe09d0724a194baf673aa1129b486a9a01b91ce	\N	active	2026-06-07 03:45:57.96+00	2026-06-07 03:45:57.96+00
QKoZPmQ2HJdYVqWb	signing.binary_data	tVD1dwx3U+UA6BdRhajxva6eDBV/SkB5Wo3xKAVaU5E=	\N	active	2026-06-07 03:45:58.56+00	2026-06-07 03:45:58.56+00
\.


--
-- Data for Name: dynamic_credential_entry; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."dynamic_credential_entry" ("credential_id", "subject_id", "resolver_id", "data", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: dynamic_credential_user_entry; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."dynamic_credential_user_entry" ("credentialId", "userId", "resolverId", "data", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: evaluation_config; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."evaluation_config" ("id", "workflowId", "name", "status", "invalidReason", "datasetSource", "datasetRef", "startNodeName", "endNodeName", "metrics", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: evaluation_collection; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."evaluation_collection" ("id", "name", "description", "workflowId", "evaluationConfigId", "createdById", "insightsCache", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: event_destinations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."event_destinations" ("id", "destination", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: execution_annotations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_annotations" ("id", "executionId", "vote", "note", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: execution_annotation_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_annotation_tags" ("annotationId", "tagId") FROM stdin;
\.


--
-- Data for Name: execution_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_data" ("executionId", "workflowData", "data", "workflowVersionId") FROM stdin;
\.


--
-- Data for Name: execution_metadata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_metadata" ("id", "executionId", "key", "value") FROM stdin;
\.


--
-- Data for Name: tag_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."tag_entity" ("name", "createdAt", "updatedAt", "id") FROM stdin;
\.


--
-- Data for Name: folder_tag; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."folder_tag" ("folderId", "tagId") FROM stdin;
\.


--
-- Data for Name: insights_metadata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."insights_metadata" ("metaId", "workflowId", "projectId", "workflowName", "projectName") FROM stdin;
\.


--
-- Data for Name: insights_by_period; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."insights_by_period" ("id", "metaId", "type", "value", "periodUnit", "periodStart") FROM stdin;
\.


--
-- Data for Name: insights_raw; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."insights_raw" ("id", "metaId", "type", "value", "timestamp") FROM stdin;
\.


--
-- Data for Name: installed_packages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."installed_packages" ("packageName", "installedVersion", "authorName", "authorEmail", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: installed_nodes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."installed_nodes" ("name", "type", "latestVersion", "package") FROM stdin;
\.


--
-- Data for Name: instance_ai_checkpoints; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_checkpoints" ("key", "runId", "threadId", "resourceId", "state", "createdAt", "updatedAt", "expiredAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_iteration_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_iteration_logs" ("id", "threadId", "taskKey", "entry", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_messages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_messages" ("id", "threadId", "content", "role", "type", "resourceId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_observation_cursors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_observation_cursors" ("observationScopeId", "lastObservedMessageId", "lastObservedAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_observation_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_observation_locks" ("observationScopeId", "taskKind", "holderId", "heldUntil", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_observational_memory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_observational_memory" ("id", "lookupKey", "scope", "threadId", "resourceId", "activeObservations", "originType", "config", "generationCount", "lastObservedAt", "pendingMessageTokens", "totalTokensObserved", "observationTokenCount", "isObserving", "isReflecting", "observedMessageIds", "observedTimezone", "bufferedObservations", "bufferedObservationTokens", "bufferedMessageIds", "bufferedReflection", "bufferedReflectionTokens", "bufferedReflectionInputTokens", "reflectedObservationLineCount", "bufferedObservationChunks", "isBufferingObservation", "isBufferingReflection", "lastBufferedAtTokens", "lastBufferedAtTime", "metadata", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_observations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_observations" ("id", "observationScopeId", "marker", "text", "parentId", "tokenCount", "status", "supersededBy", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_pending_confirmations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_pending_confirmations" ("requestId", "threadId", "userId", "kind", "runId", "toolCallId", "messageGroupId", "checkpointKey", "checkpointTaskId", "expiresAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_resources; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_resources" ("id", "workingMemory", "metadata", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_run_snapshots; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_run_snapshots" ("threadId", "runId", "messageGroupId", "runIds", "tree", "createdAt", "updatedAt", "langsmithRunId", "langsmithTraceId", "traceId", "spanId") FROM stdin;
\.


--
-- Data for Name: instance_ai_workflow_snapshots; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_workflow_snapshots" ("runId", "workflowName", "resourceId", "status", "snapshot", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_version_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_version_history" ("id", "major", "minor", "patch", "createdAt") FROM stdin;
1	2	23	4	2026-06-07 03:47:31.663+00
2	2	24	0	2026-06-07 04:13:22.091+00
\.


--
-- Data for Name: invalid_auth_token; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."invalid_auth_token" ("token", "expiresAt") FROM stdin;
\.


--
-- Data for Name: mcp_registry_server; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."mcp_registry_server" ("slug", "status", "version", "registryUpdatedAt", "data", "createdAt", "updatedAt") FROM stdin;
axiom	active	1.0.0	2026-06-11 12:28:11.99	{"id":17,"name":"co.axiom/mcp","title":"Axiom","tagline":"Connect to the Axiom MCP Server","description":"List datasets, schemas, run APL queries, and use prompts for exploration, anomalies, and monitoring.","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:52:18.335Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Xjr_Dncs4_d8a390ab33.jpeg","mimeType":"image/jpeg","theme":"light"}],"remotes":[{"id":30,"type":"sse","url":"https://mcp.axiom.co/sse"},{"id":29,"type":"streamable-http","url":"https://mcp.axiom.co/mcp"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
linear	active	1.0.0	2026-06-11 12:28:04.979	{"id":7,"name":"app.linear/linear","title":"Linear","tagline":"Connect to the Linear MCP Server","description":"MCP server for Linear project management and issue tracking","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:50:22.156Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_P3_K9_Q_jj_6b6c66c6c7.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_P3_K9_Q_jj_7d409a8856.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"id":11,"type":"sse","url":"https://mcp.linear.app/sse"},{"id":10,"type":"streamable-http","url":"https://mcp.linear.app/mcp"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
hugging-face	active	0.2.33	2026-06-11 12:28:18.177	{"id":18,"name":"co.huggingface/hf-mcp-server","title":"Hugging Face","tagline":"Connect to the Hugging Face MCP Server","description":"Connect to Hugging Face Hub and thousands of Gradio AI Applications","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:52:30.024Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_S6h_Od6z2_c35cc34669.jpeg","mimeType":"image/jpeg","theme":"light"}],"remotes":[{"id":32,"type":"streamable-http","url":"https://huggingface.co/mcp?login"},{"id":31,"type":"streamable-http","url":"https://huggingface.co/mcp"},{"id":33,"type":"streamable-http","url":"https://huggingface.co/mcp"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
amplitude	active	1.0.0	2026-06-11 12:28:25.27	{"id":11,"name":"com.amplitude/mcp-server","title":"Amplitude","tagline":"Connect to the Amplitude MCP Server","description":"Search, access, and get insights on your Amplitude data","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:51:08.257Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_G_Fjvl8_Pa_bd331a64fc.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_G_Fjvl8_Pa_a15896d97c.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"id":17,"type":"streamable-http","url":"https://mcp.amplitude.com/mcp"},{"id":18,"type":"streamable-http","url":"https://mcp.eu.amplitude.com/mcp"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
apify	active	0.10.6	2026-06-11 12:28:32.446	{"id":3,"name":"com.apify/apify-mcp-server","title":"Apify","tagline":"Connect to the Apify MCP Server","description":"Extract data from any website with thousands of scrapers, crawlers, and automations on Apify Store ⚡","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:49:36.524Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_S_Uz5c4rz_d01d21b490.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id6k3_J_n_Mi_ceeccc3a3e.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"id":5,"type":"streamable-http","url":"https://mcp.apify.com/"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
atlassian	active	1.1.1	2026-06-11 12:28:42.32	{"id":2,"name":"com.atlassian/atlassian-mcp-server","title":"Atlassian","tagline":"Connect to the Atlassian MCP Server","description":"Atlassian Rovo MCP Server","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:49:24.904Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_KV_Ejn_Mrk_716d407499.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_KV_Ejn_Mrk_1f404ecbfd.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"id":3,"type":"streamable-http","url":"https://mcp.atlassian.com/v1/mcp"},{"id":4,"type":"sse","url":"https://mcp.atlassian.com/v1/sse"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
close	active	1.0.1	2026-06-11 12:28:50.223	{"id":13,"name":"com.close/close-mcp","title":"Close","tagline":"Connect to the Close MCP Server","description":"Close CRM to manage your sales pipeline. Learn more at https://close.com or https://mcp.close.com","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:51:32.979Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idpghi9sa_C_14d2cba8bf.png","mimeType":"image/png","theme":"light"}],"remotes":[{"id":23,"type":"streamable-http","url":"https://mcp.close.com/mcp"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
git-lab	active	0.0.1	2026-06-11 12:28:56.391	{"id":6,"name":"com.gitlab/mcp","title":"GitLab","tagline":"Connect to the GitLab MCP Server","description":"Official GitLab MCP Server","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:50:10.745Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idkt3_Cw41b_9f7043ad83.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_O_Daz_Q_Zbt_f76933a2e6.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"id":9,"type":"streamable-http","url":"https://gitlab.com/api/v4/mcp"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
monday-com	active	0.0.1	2026-06-11 12:29:02.947	{"id":5,"name":"com.monday/monday.com","title":"monday.com","tagline":"Connect to the monday.com MCP Server","description":"MCP server for monday.com integration.","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:49:59.434Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idz_Vgm_C8_SV_4533eff3c2.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"id":7,"type":"streamable-http","url":"https://mcp.monday.com/mcp"},{"id":8,"type":"sse","url":"https://mcp.monday.com/sse"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
notion	active	1.0.1	2026-06-11 12:29:07.703	{"id":1,"name":"com.notion/mcp","title":"Notion","tagline":"Connect to the Notion MCP Server","description":"Official Notion MCP server","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:49:13.571Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idjb_Qg_E_jj_26d71d08b5.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idjb_Qg_E_jj_5fcfcab5f8.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"id":1,"type":"streamable-http","url":"https://mcp.notion.com/mcp"},{"id":2,"type":"sse","url":"https://mcp.notion.com/sse"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
pay-pal	active	1.0.0	2026-06-11 12:29:23.307	{"id":9,"name":"com.paypal.mcp/mcp","title":"PayPal","tagline":"Connect to the PayPal MCP Server","description":"PayPal MCP server provides access to PayPal services and operations for AI assistants","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:50:45.127Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_R_Wy_Aj_C_Dz_324a3b0a2e.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"id":13,"type":"streamable-http","url":"https://mcp.paypal.com/mcp"},{"id":14,"type":"sse","url":"https://mcp.paypal.com/sse"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
postman	active	2.8.9	2026-06-11 12:29:28.445	{"id":12,"name":"com.postman/postman-mcp-server","title":"Postman","tagline":"Connect to the Postman MCP Server","description":"A basic MCP server to operate on the Postman API.","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:51:20.254Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idr_UU_WRCO_c111cb0dea.png","mimeType":"image/png","theme":"light"}],"remotes":[{"id":19,"type":"streamable-http","url":"https://mcp.postman.com/mcp"},{"id":20,"type":"streamable-http","url":"https://mcp.postman.com/minimal"},{"id":21,"type":"streamable-http","url":"https://mcp.eu.postman.com/mcp"},{"id":22,"type":"streamable-http","url":"https://mcp.eu.postman.com/minimal"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
stripe	active	0.2.4	2026-06-11 12:29:33.086	{"id":4,"name":"com.stripe/mcp","title":"Stripe","tagline":"Connect to the Stripe MCP Server","description":"MCP server integrating with Stripe - tools for customers, products, payments, and more.","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:49:47.930Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Bn9_1_Njr_e4279db01b.jpeg","mimeType":"image/jpeg","theme":"light"}],"remotes":[{"id":6,"type":"streamable-http","url":"https://mcp.stripe.com"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
webflow	active	2.0.0	2026-06-11 12:29:37.869	{"id":8,"name":"com.webflow/mcp","title":"Webflow","tagline":"Connect to the Webflow MCP Server","description":"AI-powered design and management for Webflow Sites","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:50:33.630Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idx_GYKE_Fj1_b568d3380a.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Zp72_NUI_5_080d2c331c.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"id":12,"type":"streamable-http","url":"https://mcp.webflow.com/mcp"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
wix	active	1.0.2	2026-06-11 12:29:47.22	{"id":14,"name":"com.wix/mcp","title":"Wix","tagline":"Connect to the Wix MCP Server","description":"A Model Context Protocol server for Wix AI tools","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:51:44.311Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Qa_F_Jx_Orc_31d963143f.jpeg","mimeType":"image/jpeg","theme":"light"}],"remotes":[{"id":24,"type":"sse","url":"https://mcp.wix.com/sse"},{"id":25,"type":"streamable-http","url":"https://mcp.wix.com/mcp"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
post-hog	active	0.2.5	2026-06-11 12:29:53.047	{"id":10,"name":"io.github.PostHog/mcp","title":"PostHog","tagline":"Connect to the PostHog MCP Server","description":"Official PostHog MCP Server for product analytics, feature flags, experiments, and more.","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:50:56.421Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Yz0_Wt_S_Oc_8e4d0f0070.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"id":16,"type":"streamable-http","url":"https://mcp.posthog.com/mcp"},{"id":15,"type":"sse","url":"https://mcp.posthog.com/sse"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
prisma	active	1.0.0	2026-06-11 12:30:05.827	{"id":15,"name":"io.prisma/mcp","title":"Prisma","tagline":"Connect to the Prisma MCP Server","description":"MCP server for managing Prisma Postgres.","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:51:55.545Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idz_L_5t_H6_B_e6163aea2d.jpg","mimeType":"image/jpeg","theme":"light"}],"remotes":[{"id":26,"type":"sse","url":"https://mcp.prisma.io/sse"},{"id":27,"type":"streamable-http","url":"https://mcp.prisma.io/mcp"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
sanity	active	2.19.0	2026-06-11 12:30:10.774	{"id":16,"name":"io.sanity.www/mcp","title":"Sanity","tagline":"Connect to the Sanity MCP Server","description":"Direct access to your Sanity projects (content, datasets, releases, schemas) and agent rules","websiteUrl":null,"authType":"oauth2","isOfficial":true,"isPublished":true,"origin":"registry","createdAt":"2026-05-19T16:52:07.029Z","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Qr019q7c_e4c0ec82b7.png","mimeType":"image/png","theme":"light"}],"remotes":[{"id":28,"type":"streamable-http","url":"https://mcp.sanity.io"}],"tools":[],"tags":{"data":[]},"extendsCredential":null}	2026-06-07 03:47:46.963+00	2026-06-11 19:40:12.125+00
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."migrations" ("id", "timestamp", "name") FROM stdin;
1	1587669153312	InitialMigration1587669153312
2	1589476000887	WebhookModel1589476000887
3	1594828256133	CreateIndexStoppedAt1594828256133
4	1607431743768	MakeStoppedAtNullable1607431743768
5	1611144599516	AddWebhookId1611144599516
6	1617270242566	CreateTagEntity1617270242566
7	1620824779533	UniqueWorkflowNames1620824779533
8	1626176912946	AddwaitTill1626176912946
9	1630419189837	UpdateWorkflowCredentials1630419189837
10	1644422880309	AddExecutionEntityIndexes1644422880309
11	1646834195327	IncreaseTypeVarcharLimit1646834195327
12	1646992772331	CreateUserManagement1646992772331
13	1648740597343	LowerCaseUserEmail1648740597343
14	1652254514002	CommunityNodes1652254514002
15	1652367743993	AddUserSettings1652367743993
16	1652905585850	AddAPIKeyColumn1652905585850
17	1654090467022	IntroducePinData1654090467022
18	1658932090381	AddNodeIds1658932090381
19	1659902242948	AddJsonKeyPinData1659902242948
20	1660062385367	CreateCredentialsUserRole1660062385367
21	1663755770893	CreateWorkflowsEditorRole1663755770893
22	1664196174001	WorkflowStatistics1664196174001
23	1665484192212	CreateCredentialUsageTable1665484192212
24	1665754637025	RemoveCredentialUsageTable1665754637025
25	1669739707126	AddWorkflowVersionIdColumn1669739707126
26	1669823906995	AddTriggerCountColumn1669823906995
27	1671535397530	MessageEventBusDestinations1671535397530
28	1671726148421	RemoveWorkflowDataLoadedFlag1671726148421
29	1673268682475	DeleteExecutionsWithWorkflows1673268682475
30	1674138566000	AddStatusToExecutions1674138566000
31	1674509946020	CreateLdapEntities1674509946020
32	1675940580449	PurgeInvalidWorkflowConnections1675940580449
33	1676996103000	MigrateExecutionStatus1676996103000
34	1677236854063	UpdateRunningExecutionStatus1677236854063
35	1677501636754	CreateVariables1677501636754
36	1679416281778	CreateExecutionMetadataTable1679416281778
37	1681134145996	AddUserActivatedProperty1681134145996
38	1681134145997	RemoveSkipOwnerSetup1681134145997
39	1690000000000	MigrateIntegerKeysToString1690000000000
40	1690000000020	SeparateExecutionData1690000000020
41	1690000000030	RemoveResetPasswordColumns1690000000030
42	1690000000030	AddMfaColumns1690000000030
43	1690787606731	AddMissingPrimaryKeyOnExecutionData1690787606731
44	1691088862123	CreateWorkflowNameIndex1691088862123
45	1692967111175	CreateWorkflowHistoryTable1692967111175
46	1693491613982	ExecutionSoftDelete1693491613982
47	1693554410387	DisallowOrphanExecutions1693554410387
48	1694091729095	MigrateToTimestampTz1694091729095
49	1695128658538	AddWorkflowMetadata1695128658538
50	1695829275184	ModifyWorkflowHistoryNodesAndConnections1695829275184
51	1700571993961	AddGlobalAdminRole1700571993961
52	1705429061930	DropRoleMapping1705429061930
53	1711018413374	RemoveFailedExecutionStatus1711018413374
54	1711390882123	MoveSshKeysToDatabase1711390882123
55	1712044305787	RemoveNodesAccess1712044305787
56	1714133768519	CreateProject1714133768519
57	1714133768521	MakeExecutionStatusNonNullable1714133768521
58	1717498465931	AddActivatedAtUserSetting1717498465931
59	1720101653148	AddConstraintToExecutionMetadata1720101653148
60	1721377157740	FixExecutionMetadataSequence1721377157740
61	1723627610222	CreateInvalidAuthTokenTable1723627610222
62	1723796243146	RefactorExecutionIndices1723796243146
63	1724753530828	CreateAnnotationTables1724753530828
64	1724951148974	AddApiKeysTable1724951148974
65	1726606152711	CreateProcessedDataTable1726606152711
66	1727427440136	SeparateExecutionCreationFromStart1727427440136
67	1728659839644	AddMissingPrimaryKeyOnAnnotationTagMapping1728659839644
68	1729607673464	UpdateProcessedDataValueColumnToText1729607673464
69	1729607673469	AddProjectIcons1729607673469
70	1730386903556	CreateTestDefinitionTable1730386903556
71	1731404028106	AddDescriptionToTestDefinition1731404028106
72	1731582748663	MigrateTestDefinitionKeyToString1731582748663
73	1732271325258	CreateTestMetricTable1732271325258
74	1732549866705	CreateTestRun1732549866705
75	1733133775640	AddMockedNodesColumnToTestDefinition1733133775640
76	1734479635324	AddManagedColumnToCredentialsTable1734479635324
77	1736172058779	AddStatsColumnsToTestRun1736172058779
78	1736947513045	CreateTestCaseExecutionTable1736947513045
79	1737715421462	AddErrorColumnsToTestRuns1737715421462
80	1738709609940	CreateFolderTable1738709609940
81	1739549398681	CreateAnalyticsTables1739549398681
82	1740445074052	UpdateParentFolderIdColumn1740445074052
83	1741167584277	RenameAnalyticsToInsights1741167584277
84	1742918400000	AddScopesColumnToApiKeys1742918400000
85	1745322634000	ClearEvaluation1745322634000
86	1745587087521	AddWorkflowStatisticsRootCount1745587087521
87	1745934666076	AddWorkflowArchivedColumn1745934666076
88	1745934666077	DropRoleTable1745934666077
89	1747824239000	AddProjectDescriptionColumn1747824239000
90	1750252139166	AddLastActiveAtColumnToUser1750252139166
91	1750252139166	AddScopeTables1750252139166
92	1750252139167	AddRolesTables1750252139167
93	1750252139168	LinkRoleToUserTable1750252139168
94	1750252139170	RemoveOldRoleColumn1750252139170
95	1752669793000	AddInputsOutputsToTestCaseExecution1752669793000
96	1753953244168	LinkRoleToProjectRelationTable1753953244168
97	1754475614601	CreateDataStoreTables1754475614601
98	1754475614602	ReplaceDataStoreTablesWithDataTables1754475614602
99	1756906557570	AddTimestampsToRoleAndRoleIndexes1756906557570
100	1758731786132	AddAudienceColumnToApiKeys1758731786132
101	1758794506893	AddProjectIdToVariableTable1758794506893
102	1759399811000	ChangeValueTypesForInsights1759399811000
103	1760019379982	CreateChatHubTables1760019379982
104	1760020000000	CreateChatHubAgentTable1760020000000
105	1760020838000	UniqueRoleNames1760020838000
106	1760116750277	CreateOAuthEntities1760116750277
107	1760314000000	CreateWorkflowDependencyTable1760314000000
108	1760965142113	DropUnusedChatHubColumns1760965142113
109	1761047826451	AddWorkflowVersionColumn1761047826451
110	1761655473000	ChangeDependencyInfoToJson1761655473000
111	1761773155024	AddAttachmentsToChatHubMessages1761773155024
112	1761830340990	AddToolsColumnToChatHubTables1761830340990
113	1762177736257	AddWorkflowDescriptionColumn1762177736257
114	1762763704614	BackfillMissingWorkflowHistoryRecords1762763704614
115	1762771264000	ChangeDefaultForIdInUserTable1762771264000
116	1762771954619	AddIsGlobalColumnToCredentialsTable1762771954619
117	1762847206508	AddWorkflowHistoryAutoSaveFields1762847206508
118	1763047800000	AddActiveVersionIdColumn1763047800000
119	1763048000000	ActivateExecuteWorkflowTriggerWorkflows1763048000000
120	1763572724000	ChangeOAuthStateColumnToUnboundedVarchar1763572724000
121	1763716655000	CreateBinaryDataTable1763716655000
122	1764167920585	CreateWorkflowPublishHistoryTable1764167920585
123	1764276827837	AddCreatorIdToProjectTable1764276827837
124	1764682447000	CreateDynamicCredentialResolverTable1764682447000
125	1764689388394	AddDynamicCredentialEntryTable1764689388394
126	1765448186933	BackfillMissingWorkflowHistoryRecords1765448186933
127	1765459448000	AddResolvableFieldsToCredentials1765459448000
128	1765788427674	AddIconToAgentTable1765788427674
129	1765804780000	ConvertAgentIdToUuid1765804780000
130	1765886667897	AddAgentIdForeignKeys1765886667897
131	1765892199653	AddWorkflowVersionIdToExecutionData1765892199653
132	1766064542000	AddWorkflowPublishScopeToProjectRoles1766064542000
133	1766068346315	AddChatMessageIndices1766068346315
134	1766500000000	ExpandInsightsWorkflowIdLength1766500000000
135	1767018516000	ChangeWorkflowStatisticsFKToNoAction1767018516000
136	1768402473068	ExpandModelColumnLength1768402473068
137	1768557000000	AddStoredAtToExecutionEntity1768557000000
138	1768901721000	AddDynamicCredentialUserEntryTable1768901721000
139	1769000000000	AddPublishedVersionIdToWorkflowDependency1769000000000
140	1769433700000	CreateSecretsProviderConnectionTables1769433700000
141	1769698710000	CreateWorkflowPublishedVersionTable1769698710000
142	1769784356000	ExpandSubjectIDColumnLength1769784356000
143	1769900001000	AddWorkflowUnpublishScopeToCustomRoles1769900001000
144	1770000000000	CreateChatHubToolsTable1770000000000
145	1770000000000	ExpandProviderIdColumnLength1770000000000
146	1770220686000	CreateWorkflowBuilderSessionTable1770220686000
147	1771417407753	AddScalingFieldsToTestRun1771417407753
148	1771500000000	MigrateExternalSecretsToEntityStorage1771500000000
149	1771500000001	AddUnshareScopeToCustomRoles1771500000001
150	1771500000002	AddFilesColumnToChatHubAgents1771500000002
151	1772000000000	AddSuggestedPromptsToAgentTable1772000000000
152	1772619247761	AddRoleColumnToProjectSecretsProviderAccess1772619247761
153	1772619247762	ChangeWorkflowPublishedVersionFKsToRestrict1772619247762
154	1772700000000	AddTypeToChatHubSessions1772700000000
155	1772800000000	CreateRoleMappingRuleTable1772800000000
156	1773000000000	CreateCredentialDependencyTable1773000000000
157	1774280963551	AddRestoreFieldsToWorkflowBuilderSession1774280963551
158	1774854660000	CreateInstanceVersionHistoryTable1774854660000
159	1775000000000	CreateInstanceAiTables1775000000000
160	1775116241000	CreateTokenExchangeJtiTable1775116241000
161	1775740765000	ChangeWorkflowPublishHistoryVersionIdToSetNull1775740765000
162	1776000000000	CreateTrustedKeyTables1776000000000
163	1776150756000	CreateFavoritesTable1776150756000
164	1777000000000	CreateDeploymentKeyTable1777000000000
165	1777023444000	AddJweKeyIndexesToDeploymentKey1777023444000
166	1777045000000	AddTracingContextToExecution1777045000000
167	1777100000000	AddLangsmithIdsToInstanceAiRunSnapshots1777100000000
168	1777281990043	CreateAiBuilderTemporaryWorkflowTable1777281990043
169	1777420800000	ExpandVariablesValueColumnToText1777420800000
170	1777996709110	AddRunIndexToTestCaseExecution1777996709110
171	1778000000000	AddExecutionDeduplicationKey1778000000000
172	1778100000000	CreateEvaluationConfig1778100000000
173	1778100001000	AddWorkflowVersionToTestRun1778100001000
174	1778100002000	AddEvaluationConfigColumnsToTestRun1778100002000
175	1778496086558	CreateEvaluationCollection1778496086558
176	1783000000000	CreateAgentTables1783000000000
177	1783000000001	CreateAgentExecutionTables1783000000001
178	1784000000000	CreateAgentObservationTables1784000000000
179	1784000000001	ReplaceAgentObservationTables1784000000001
180	1784000000002	DropAgentExecutionWorkingMemory1784000000002
181	1784000000003	LimitWorkflowVersionTriggerToContent1784000000003
182	1784000000004	AddInsightsRawTimestampIdIndex1784000000004
183	1784000000005	CreateMcpRegistryServerTable1784000000005
184	1784000000006	AddNodeGroupsColumnToWorkflowAndHistory1784000000006
185	1784000000007	CreateInstanceAiCheckpointTable1784000000007
186	1784000000008	ResetInstanceAiNativePersistence1784000000008
187	1784000000009	CreateAgentMemoryEntryTables1784000000009
188	1784000000010	RefactorAgentObservationScope1784000000010
189	1784000000011	CreateAgentHistoryTable1784000000011
190	1784000000012	CreateInstanceAiObservationTables1784000000012
191	1784000000013	SplitRedactionScopeInCustomRoles1784000000013
192	1784000000014	PersistInstanceAiPendingConfirmations1784000000014
193	1784000000016	UseSlugAsPrimaryKeyInMcpRegistryServer1784000000016
194	1784000000015	AddSourceWorkflowIdToWorkflow1784000000015
195	1784000000017	AddLastUsedAtToApiKey1784000000017
196	1784000000018	CreateAgentFilesTable1784000000018
197	1784000000019	AddCustomTelemetryTagsToProject1784000000019
198	1784000000020	CreateWorkflowPublicationOutboxTable1784000000020
199	1784000000021	CreateAgentTaskDefinitionTable1784000000021
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."oauth_clients" ("id", "name", "redirectUris", "grantTypes", "clientSecret", "clientSecretExpiresAt", "tokenEndpointAuthMethod", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: oauth_access_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."oauth_access_tokens" ("token", "clientId", "userId") FROM stdin;
\.


--
-- Data for Name: oauth_authorization_codes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."oauth_authorization_codes" ("code", "clientId", "userId", "redirectUri", "codeChallenge", "codeChallengeMethod", "expiresAt", "state", "used", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: oauth_refresh_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."oauth_refresh_tokens" ("token", "clientId", "userId", "expiresAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: oauth_user_consents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."oauth_user_consents" ("id", "userId", "clientId", "grantedAt") FROM stdin;
\.


--
-- Data for Name: processed_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."processed_data" ("workflowId", "context", "createdAt", "updatedAt", "value") FROM stdin;
\.


--
-- Data for Name: project_relation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."project_relation" ("projectId", "userId", "role", "createdAt", "updatedAt") FROM stdin;
8Fybg8ceT48vNqp5	2cc0625e-a1ad-4768-918c-750c9e2de5f4	project:personalOwner	2026-06-07 03:36:11.168+00	2026-06-07 03:36:11.168+00
\.


--
-- Data for Name: secrets_provider_connection; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."secrets_provider_connection" ("id", "providerKey", "type", "encryptedSettings", "isEnabled", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: project_secrets_provider_access; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."project_secrets_provider_access" ("secretsProviderConnectionId", "projectId", "createdAt", "updatedAt", "role") FROM stdin;
\.


--
-- Data for Name: role_mapping_rule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."role_mapping_rule" ("id", "expression", "role", "type", "order", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: role_mapping_rule_project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."role_mapping_rule_project" ("roleMappingRuleId", "projectId") FROM stdin;
\.


--
-- Data for Name: scope; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."scope" ("slug", "displayName", "description") FROM stdin;
workflow:unpublish	Unpublish Workflow	Allows unpublishing workflows.
workflow:unshare	Unshare Workflow	Allows removing workflow shares.
credential:unshare	Unshare Credential	Allows removing credential shares.
agent:create	Create Agent	Allows creating new agents in a project.
agent:read	Read Agent	Allows reading agent configuration and history.
agent:update	Update Agent	Allows updating, building, publishing, and managing integrations of agents.
agent:delete	Delete Agent	Allows deleting agents.
agent:list	List Agents	Allows listing agents in a project.
agent:execute	Execute Agent	Allows running agents in chat.
agent:publish	Publish Agent	Allows publishing agents.
agent:unpublish	Unpublish Agent	Allows unpublishing agents.
agent:manage	agent:manage	\N
agent:*	agent:*	\N
aiAssistant:manage	Manage AI Usage	Allows managing AI Usage settings.
aiAssistant:*	aiAssistant:*	\N
annotationTag:create	Create Annotation Tag	Allows creating new annotation tags.
annotationTag:read	annotationTag:read	\N
annotationTag:update	annotationTag:update	\N
annotationTag:delete	annotationTag:delete	\N
annotationTag:list	annotationTag:list	\N
annotationTag:*	annotationTag:*	\N
auditLogs:manage	auditLogs:manage	\N
auditLogs:*	auditLogs:*	\N
banner:dismiss	banner:dismiss	\N
banner:*	banner:*	\N
community:register	community:register	\N
community:*	community:*	\N
communityPackage:install	communityPackage:install	\N
communityPackage:uninstall	communityPackage:uninstall	\N
communityPackage:update	communityPackage:update	\N
communityPackage:list	communityPackage:list	\N
communityPackage:manage	communityPackage:manage	\N
communityPackage:*	communityPackage:*	\N
credential:share	credential:share	\N
credential:shareGlobally	credential:shareGlobally	\N
credential:move	credential:move	\N
credential:create	credential:create	\N
credential:read	credential:read	\N
credential:update	credential:update	\N
credential:delete	credential:delete	\N
credential:list	credential:list	\N
credential:*	credential:*	\N
externalSecretsProvider:sync	externalSecretsProvider:sync	\N
externalSecretsProvider:create	externalSecretsProvider:create	\N
externalSecretsProvider:read	externalSecretsProvider:read	\N
externalSecretsProvider:update	externalSecretsProvider:update	\N
externalSecretsProvider:delete	externalSecretsProvider:delete	\N
externalSecretsProvider:list	externalSecretsProvider:list	\N
externalSecretsProvider:*	externalSecretsProvider:*	\N
externalSecret:list	externalSecret:list	\N
externalSecret:*	externalSecret:*	\N
eventBusDestination:test	eventBusDestination:test	\N
eventBusDestination:create	eventBusDestination:create	\N
eventBusDestination:read	eventBusDestination:read	\N
eventBusDestination:update	eventBusDestination:update	\N
eventBusDestination:delete	eventBusDestination:delete	\N
eventBusDestination:list	eventBusDestination:list	\N
eventBusDestination:*	eventBusDestination:*	\N
ldap:sync	ldap:sync	\N
ldap:manage	ldap:manage	\N
ldap:*	ldap:*	\N
license:manage	license:manage	\N
license:*	license:*	\N
logStreaming:manage	logStreaming:manage	\N
logStreaming:*	logStreaming:*	\N
orchestration:read	orchestration:read	\N
orchestration:list	orchestration:list	\N
orchestration:*	orchestration:*	\N
project:create	project:create	\N
project:read	project:read	\N
project:update	project:update	\N
project:delete	project:delete	\N
project:list	project:list	\N
project:*	project:*	\N
saml:manage	saml:manage	\N
saml:*	saml:*	\N
securityAudit:generate	securityAudit:generate	\N
securityAudit:*	securityAudit:*	\N
securitySettings:manage	securitySettings:manage	\N
securitySettings:*	securitySettings:*	\N
sourceControl:pull	sourceControl:pull	\N
sourceControl:push	sourceControl:push	\N
sourceControl:manage	sourceControl:manage	\N
sourceControl:*	sourceControl:*	\N
tag:create	tag:create	\N
tag:read	tag:read	\N
tag:update	tag:update	\N
tag:delete	tag:delete	\N
tag:list	tag:list	\N
tag:*	tag:*	\N
user:resetPassword	user:resetPassword	\N
user:changeRole	user:changeRole	\N
user:enforceMfa	user:enforceMfa	\N
user:generateInviteLink	user:generateInviteLink	\N
user:create	user:create	\N
user:read	user:read	\N
user:update	user:update	\N
user:delete	user:delete	\N
user:list	user:list	\N
user:*	user:*	\N
variable:create	variable:create	\N
variable:read	variable:read	\N
variable:update	variable:update	\N
variable:delete	variable:delete	\N
variable:list	variable:list	\N
variable:*	variable:*	\N
projectVariable:create	projectVariable:create	\N
projectVariable:read	projectVariable:read	\N
projectVariable:update	projectVariable:update	\N
projectVariable:delete	projectVariable:delete	\N
projectVariable:list	projectVariable:list	\N
projectVariable:*	projectVariable:*	\N
workersView:manage	workersView:manage	\N
workersView:*	workersView:*	\N
workflow:share	workflow:share	\N
workflow:execute	workflow:execute	\N
workflow:execute-chat	workflow:execute-chat	\N
workflow:export	Export Workflow	Allows including workflows in a portable package export.
workflow:move	workflow:move	\N
workflow:activate	workflow:activate	\N
workflow:deactivate	workflow:deactivate	\N
workflow:create	workflow:create	\N
workflow:read	workflow:read	\N
workflow:update	workflow:update	\N
workflow:delete	workflow:delete	\N
workflow:list	workflow:list	\N
workflow:*	workflow:*	\N
folder:create	folder:create	\N
folder:read	folder:read	\N
folder:update	folder:update	\N
folder:delete	folder:delete	\N
folder:list	folder:list	\N
folder:move	folder:move	\N
folder:*	folder:*	\N
insights:list	insights:list	\N
insights:read	Read Insights	Allows reading insights data.
insights:*	insights:*	\N
oidc:manage	oidc:manage	\N
oidc:*	oidc:*	\N
provisioning:manage	provisioning:manage	\N
provisioning:*	provisioning:*	\N
dataTable:create	dataTable:create	\N
dataTable:read	dataTable:read	\N
dataTable:update	dataTable:update	\N
dataTable:delete	dataTable:delete	\N
dataTable:list	dataTable:list	\N
dataTable:readRow	dataTable:readRow	\N
dataTable:writeRow	dataTable:writeRow	\N
dataTable:readColumn	dataTable:readColumn	\N
dataTable:writeColumn	dataTable:writeColumn	\N
dataTable:listProject	dataTable:listProject	\N
dataTable:*	dataTable:*	\N
execution:delete	execution:delete	\N
execution:read	execution:read	\N
execution:retry	execution:retry	\N
execution:list	execution:list	\N
execution:get	execution:get	\N
execution:reveal	execution:reveal	\N
execution:*	execution:*	\N
workflowTags:update	workflowTags:update	\N
workflowTags:list	workflowTags:list	\N
workflowTags:*	workflowTags:*	\N
role:manage	role:manage	\N
role:*	role:*	\N
mcp:manage	mcp:manage	\N
mcp:oauth	mcp:oauth	\N
mcp:*	mcp:*	\N
mcpApiKey:create	mcpApiKey:create	\N
mcpApiKey:rotate	mcpApiKey:rotate	\N
mcpApiKey:*	mcpApiKey:*	\N
chatHub:manage	chatHub:manage	\N
chatHub:message	chatHub:message	\N
chatHub:*	chatHub:*	\N
chatHubAgent:create	chatHubAgent:create	\N
chatHubAgent:read	chatHubAgent:read	\N
chatHubAgent:update	chatHubAgent:update	\N
chatHubAgent:delete	chatHubAgent:delete	\N
chatHubAgent:list	chatHubAgent:list	\N
chatHubAgent:*	chatHubAgent:*	\N
breakingChanges:list	breakingChanges:list	\N
breakingChanges:*	breakingChanges:*	\N
apiKey:manage	apiKey:manage	\N
apiKey:*	apiKey:*	\N
encryptionKey:manage	Manage Encryption Keys	Allows listing and rotating instance encryption keys.
encryptionKey:*	encryptionKey:*	\N
credentialResolver:create	credentialResolver:create	\N
credentialResolver:read	credentialResolver:read	\N
credentialResolver:update	credentialResolver:update	\N
credentialResolver:delete	credentialResolver:delete	\N
credentialResolver:list	credentialResolver:list	\N
credentialResolver:*	credentialResolver:*	\N
instanceAi:message	instanceAi:message	\N
instanceAi:manage	instanceAi:manage	\N
instanceAi:gateway	instanceAi:gateway	\N
instanceAi:*	instanceAi:*	\N
roleMappingRule:create	roleMappingRule:create	\N
roleMappingRule:read	roleMappingRule:read	\N
roleMappingRule:update	roleMappingRule:update	\N
roleMappingRule:delete	roleMappingRule:delete	\N
roleMappingRule:list	roleMappingRule:list	\N
roleMappingRule:*	roleMappingRule:*	\N
*	*	\N
workflow:publish	Publish Workflow	Allows publishing workflows.
workflow:enableRedaction	workflow:enableRedaction	\N
workflow:disableRedaction	workflow:disableRedaction	\N
workflow:import	Import Workflow	Allows importing workflows from a portable package into the project.
\.


--
-- Data for Name: role_scope; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."role_scope" ("roleSlug", "scopeSlug") FROM stdin;
global:owner	workflow:unpublish
global:owner	workflow:unshare
global:owner	credential:unshare
global:owner	agent:create
global:owner	agent:read
global:owner	agent:update
global:owner	agent:delete
global:owner	agent:list
global:owner	agent:execute
global:owner	agent:publish
global:owner	agent:unpublish
global:owner	agent:manage
global:owner	aiAssistant:manage
global:owner	annotationTag:create
global:owner	annotationTag:read
global:owner	annotationTag:update
global:owner	annotationTag:delete
global:owner	annotationTag:list
global:owner	auditLogs:manage
global:owner	banner:dismiss
global:owner	community:register
global:owner	communityPackage:install
global:owner	communityPackage:uninstall
global:owner	communityPackage:update
global:owner	communityPackage:list
global:owner	credential:share
global:owner	credential:shareGlobally
global:owner	credential:move
global:owner	credential:create
global:owner	credential:read
global:owner	credential:update
global:owner	credential:delete
global:owner	credential:list
global:owner	externalSecretsProvider:sync
global:owner	externalSecretsProvider:create
global:owner	externalSecretsProvider:read
global:owner	externalSecretsProvider:update
global:owner	externalSecretsProvider:delete
global:owner	externalSecretsProvider:list
global:owner	externalSecret:list
global:owner	eventBusDestination:test
global:owner	eventBusDestination:create
global:owner	eventBusDestination:read
global:owner	eventBusDestination:update
global:owner	eventBusDestination:delete
global:owner	eventBusDestination:list
global:owner	ldap:sync
global:owner	ldap:manage
global:owner	license:manage
global:owner	logStreaming:manage
global:owner	orchestration:read
global:owner	project:create
global:owner	project:read
global:owner	project:update
global:owner	project:delete
global:owner	project:list
global:owner	saml:manage
global:owner	securityAudit:generate
global:owner	securitySettings:manage
global:owner	sourceControl:pull
global:owner	sourceControl:push
global:owner	sourceControl:manage
global:owner	tag:create
global:owner	tag:read
global:owner	tag:update
global:owner	tag:delete
global:owner	tag:list
global:owner	user:resetPassword
global:owner	user:changeRole
global:owner	user:enforceMfa
global:owner	user:generateInviteLink
global:owner	user:create
global:owner	user:read
global:owner	user:update
global:owner	user:delete
global:owner	user:list
global:owner	variable:create
global:owner	variable:read
global:owner	variable:update
global:owner	variable:delete
global:owner	variable:list
global:owner	projectVariable:create
global:owner	projectVariable:read
global:owner	projectVariable:update
global:owner	projectVariable:delete
global:owner	projectVariable:list
global:owner	workersView:manage
global:owner	workflow:share
global:owner	workflow:execute
global:owner	workflow:execute-chat
global:owner	workflow:export
global:owner	workflow:move
global:owner	workflow:create
global:owner	workflow:read
global:owner	workflow:update
global:owner	workflow:delete
global:owner	workflow:list
global:owner	folder:create
global:owner	folder:read
global:owner	folder:update
global:owner	folder:delete
global:owner	folder:list
global:owner	folder:move
global:owner	insights:list
global:owner	insights:read
global:owner	oidc:manage
global:owner	provisioning:manage
global:owner	dataTable:create
global:owner	dataTable:read
global:owner	dataTable:update
global:owner	dataTable:delete
global:owner	dataTable:list
global:owner	dataTable:readRow
global:owner	dataTable:writeRow
global:owner	dataTable:readColumn
global:owner	dataTable:writeColumn
global:owner	dataTable:listProject
global:owner	execution:reveal
global:owner	role:manage
global:owner	mcp:manage
global:owner	mcp:oauth
global:owner	mcpApiKey:create
global:owner	mcpApiKey:rotate
global:owner	chatHub:manage
global:owner	chatHub:message
global:owner	chatHubAgent:create
global:owner	chatHubAgent:read
global:owner	chatHubAgent:update
global:owner	chatHubAgent:delete
global:owner	chatHubAgent:list
global:owner	breakingChanges:list
global:owner	apiKey:manage
global:owner	encryptionKey:manage
global:owner	credentialResolver:create
global:owner	credentialResolver:read
global:owner	credentialResolver:update
global:owner	credentialResolver:delete
global:owner	credentialResolver:list
global:owner	instanceAi:message
global:owner	instanceAi:manage
global:owner	instanceAi:gateway
global:owner	roleMappingRule:create
global:owner	roleMappingRule:read
global:owner	roleMappingRule:update
global:owner	roleMappingRule:delete
global:owner	roleMappingRule:list
global:owner	workflow:publish
global:owner	workflow:enableRedaction
global:owner	workflow:disableRedaction
global:admin	workflow:unpublish
global:admin	workflow:unshare
global:admin	credential:unshare
global:admin	agent:create
global:admin	agent:read
global:admin	agent:update
global:admin	agent:delete
global:admin	agent:list
global:admin	agent:execute
global:admin	agent:publish
global:admin	agent:unpublish
global:admin	agent:manage
global:admin	aiAssistant:manage
global:admin	annotationTag:create
global:admin	annotationTag:read
global:admin	annotationTag:update
global:admin	annotationTag:delete
global:admin	annotationTag:list
global:admin	auditLogs:manage
global:admin	banner:dismiss
global:admin	community:register
global:admin	communityPackage:install
global:admin	communityPackage:uninstall
global:admin	communityPackage:update
global:admin	communityPackage:list
global:admin	credential:share
global:admin	credential:shareGlobally
global:admin	credential:move
global:admin	credential:create
global:admin	credential:read
global:admin	credential:update
global:admin	credential:delete
global:admin	credential:list
global:admin	externalSecretsProvider:sync
global:admin	externalSecretsProvider:create
global:admin	externalSecretsProvider:read
global:admin	externalSecretsProvider:update
global:admin	externalSecretsProvider:delete
global:admin	externalSecretsProvider:list
global:admin	externalSecret:list
global:admin	eventBusDestination:test
global:admin	eventBusDestination:create
global:admin	eventBusDestination:read
global:admin	eventBusDestination:update
global:admin	eventBusDestination:delete
global:admin	eventBusDestination:list
global:admin	ldap:sync
global:admin	ldap:manage
global:admin	license:manage
global:admin	logStreaming:manage
global:admin	orchestration:read
global:admin	project:create
global:admin	project:read
global:admin	project:update
global:admin	project:delete
global:admin	project:list
global:admin	saml:manage
global:admin	securityAudit:generate
global:admin	securitySettings:manage
global:admin	sourceControl:pull
global:admin	sourceControl:push
global:admin	sourceControl:manage
global:admin	tag:create
global:admin	tag:read
global:admin	tag:update
global:admin	tag:delete
global:admin	tag:list
global:admin	user:resetPassword
global:admin	user:changeRole
global:admin	user:enforceMfa
global:admin	user:generateInviteLink
global:admin	user:create
global:admin	user:read
global:admin	user:update
global:admin	user:delete
global:admin	user:list
global:admin	variable:create
global:admin	variable:read
global:admin	variable:update
global:admin	variable:delete
global:admin	variable:list
global:admin	projectVariable:create
global:admin	projectVariable:read
global:admin	projectVariable:update
global:admin	projectVariable:delete
global:admin	projectVariable:list
global:admin	workersView:manage
global:admin	workflow:share
global:admin	workflow:execute
global:admin	workflow:execute-chat
global:admin	workflow:export
global:admin	workflow:move
global:admin	workflow:create
global:admin	workflow:read
global:admin	workflow:update
global:admin	workflow:delete
global:admin	workflow:list
global:admin	folder:create
global:admin	folder:read
global:admin	folder:update
global:admin	folder:delete
global:admin	folder:list
global:admin	folder:move
global:admin	insights:list
global:admin	insights:read
global:admin	oidc:manage
global:admin	provisioning:manage
global:admin	dataTable:create
global:admin	dataTable:read
global:admin	dataTable:update
global:admin	dataTable:delete
global:admin	dataTable:list
global:admin	dataTable:readRow
global:admin	dataTable:writeRow
global:admin	dataTable:readColumn
global:admin	dataTable:writeColumn
global:admin	dataTable:listProject
global:admin	execution:reveal
global:admin	role:manage
global:admin	mcp:manage
global:admin	mcp:oauth
global:admin	mcpApiKey:create
global:admin	mcpApiKey:rotate
global:admin	chatHub:manage
global:admin	chatHub:message
global:admin	chatHubAgent:create
global:admin	chatHubAgent:read
global:admin	chatHubAgent:update
global:admin	chatHubAgent:delete
global:admin	chatHubAgent:list
global:admin	breakingChanges:list
global:admin	apiKey:manage
global:admin	encryptionKey:manage
global:admin	credentialResolver:create
global:admin	credentialResolver:read
global:admin	credentialResolver:update
global:admin	credentialResolver:delete
global:admin	credentialResolver:list
global:admin	instanceAi:message
global:admin	instanceAi:manage
global:admin	instanceAi:gateway
global:admin	roleMappingRule:create
global:admin	roleMappingRule:read
global:admin	roleMappingRule:update
global:admin	roleMappingRule:delete
global:admin	roleMappingRule:list
global:admin	workflow:publish
global:admin	workflow:enableRedaction
global:admin	workflow:disableRedaction
global:member	annotationTag:create
global:member	annotationTag:read
global:member	annotationTag:update
global:member	annotationTag:delete
global:member	annotationTag:list
global:member	eventBusDestination:test
global:member	eventBusDestination:list
global:member	tag:create
global:member	tag:read
global:member	tag:update
global:member	tag:list
global:member	user:list
global:member	variable:read
global:member	variable:list
global:member	dataTable:list
global:member	mcp:oauth
global:member	mcpApiKey:create
global:member	mcpApiKey:rotate
global:member	chatHub:message
global:member	chatHubAgent:create
global:member	chatHubAgent:read
global:member	chatHubAgent:update
global:member	chatHubAgent:delete
global:member	chatHubAgent:list
global:member	apiKey:manage
global:member	credentialResolver:list
global:member	instanceAi:message
global:member	instanceAi:gateway
global:chatUser	chatHub:message
global:chatUser	chatHubAgent:create
global:chatUser	chatHubAgent:read
global:chatUser	chatHubAgent:update
global:chatUser	chatHubAgent:delete
global:chatUser	chatHubAgent:list
project:admin	workflow:unpublish
project:admin	credential:unshare
project:admin	agent:create
project:admin	agent:read
project:admin	agent:update
project:admin	agent:delete
project:admin	agent:list
project:admin	agent:execute
project:admin	agent:publish
project:admin	agent:unpublish
project:admin	credential:share
project:admin	credential:move
project:admin	credential:create
project:admin	credential:read
project:admin	credential:update
project:admin	credential:delete
project:admin	credential:list
project:admin	project:read
project:admin	project:update
project:admin	project:delete
project:admin	project:list
project:admin	sourceControl:push
project:admin	projectVariable:create
project:admin	projectVariable:read
project:admin	projectVariable:update
project:admin	projectVariable:delete
project:admin	projectVariable:list
project:admin	workflow:execute
project:admin	workflow:execute-chat
project:admin	workflow:export
project:admin	workflow:move
project:admin	workflow:create
project:admin	workflow:read
project:admin	workflow:update
project:admin	workflow:delete
project:admin	workflow:list
project:admin	folder:create
project:admin	folder:read
project:admin	folder:update
project:admin	folder:delete
project:admin	folder:list
project:admin	folder:move
project:admin	dataTable:create
project:admin	dataTable:read
project:admin	dataTable:update
project:admin	dataTable:delete
project:admin	dataTable:readRow
project:admin	dataTable:writeRow
project:admin	dataTable:readColumn
project:admin	dataTable:writeColumn
project:admin	dataTable:listProject
project:admin	execution:reveal
project:admin	workflow:publish
project:admin	workflow:enableRedaction
project:admin	workflow:disableRedaction
project:personalOwner	workflow:unpublish
project:personalOwner	workflow:unshare
project:personalOwner	credential:unshare
project:personalOwner	agent:create
project:personalOwner	agent:read
project:personalOwner	agent:update
project:personalOwner	agent:delete
project:personalOwner	agent:list
project:personalOwner	agent:execute
project:personalOwner	agent:publish
project:personalOwner	agent:unpublish
project:personalOwner	credential:share
project:personalOwner	credential:move
project:personalOwner	credential:create
project:personalOwner	credential:read
project:personalOwner	credential:update
project:personalOwner	credential:delete
project:personalOwner	credential:list
project:personalOwner	project:read
project:personalOwner	project:list
project:personalOwner	workflow:share
project:personalOwner	workflow:execute
project:personalOwner	workflow:execute-chat
project:personalOwner	workflow:export
project:personalOwner	workflow:move
project:personalOwner	workflow:create
project:personalOwner	workflow:read
project:personalOwner	workflow:update
project:personalOwner	workflow:delete
project:personalOwner	workflow:list
project:personalOwner	folder:create
project:personalOwner	folder:read
project:personalOwner	folder:update
project:personalOwner	folder:delete
project:personalOwner	folder:list
project:personalOwner	folder:move
project:personalOwner	dataTable:create
project:personalOwner	dataTable:read
project:personalOwner	dataTable:update
project:personalOwner	dataTable:delete
project:personalOwner	dataTable:readRow
project:personalOwner	dataTable:writeRow
project:personalOwner	dataTable:readColumn
project:personalOwner	dataTable:writeColumn
project:personalOwner	dataTable:listProject
project:personalOwner	execution:reveal
project:personalOwner	workflow:publish
project:personalOwner	workflow:enableRedaction
project:personalOwner	workflow:disableRedaction
project:editor	workflow:unpublish
project:editor	agent:create
project:editor	agent:read
project:editor	agent:update
project:editor	agent:delete
project:editor	agent:list
project:editor	agent:execute
project:editor	agent:publish
project:editor	agent:unpublish
project:editor	credential:create
project:editor	credential:read
project:editor	credential:update
project:editor	credential:delete
project:editor	credential:list
project:editor	project:read
project:editor	project:list
project:editor	projectVariable:create
project:editor	projectVariable:read
project:editor	projectVariable:update
project:editor	projectVariable:delete
project:editor	projectVariable:list
project:editor	workflow:execute
project:editor	workflow:execute-chat
project:editor	workflow:export
project:editor	workflow:create
project:editor	workflow:read
project:editor	workflow:update
project:editor	workflow:delete
project:editor	workflow:list
project:editor	folder:create
project:editor	folder:read
project:editor	folder:update
project:editor	folder:delete
project:editor	folder:list
project:editor	dataTable:create
project:editor	dataTable:read
project:editor	dataTable:update
project:editor	dataTable:delete
project:editor	dataTable:readRow
project:editor	dataTable:writeRow
project:editor	dataTable:readColumn
project:editor	dataTable:writeColumn
project:editor	dataTable:listProject
project:editor	workflow:publish
project:viewer	agent:read
project:viewer	agent:list
project:viewer	agent:execute
project:viewer	credential:read
project:viewer	credential:list
project:viewer	project:read
project:viewer	project:list
project:viewer	projectVariable:read
project:viewer	projectVariable:list
project:viewer	workflow:execute-chat
project:viewer	workflow:export
project:viewer	workflow:read
project:viewer	workflow:list
project:viewer	folder:read
project:viewer	folder:list
project:viewer	dataTable:read
project:viewer	dataTable:readRow
project:viewer	dataTable:readColumn
project:viewer	dataTable:listProject
project:chatUser	agent:execute
project:chatUser	workflow:execute-chat
credential:owner	credential:unshare
credential:owner	credential:share
credential:owner	credential:move
credential:owner	credential:read
credential:owner	credential:update
credential:owner	credential:delete
credential:user	credential:read
workflow:owner	workflow:unpublish
workflow:owner	workflow:unshare
workflow:owner	workflow:share
workflow:owner	workflow:execute
workflow:owner	workflow:execute-chat
workflow:owner	workflow:export
workflow:owner	workflow:move
workflow:owner	workflow:read
workflow:owner	workflow:update
workflow:owner	workflow:delete
workflow:owner	execution:reveal
workflow:owner	workflow:publish
workflow:owner	workflow:enableRedaction
workflow:owner	workflow:disableRedaction
workflow:editor	workflow:unpublish
workflow:editor	workflow:execute
workflow:editor	workflow:execute-chat
workflow:editor	workflow:export
workflow:editor	workflow:read
workflow:editor	workflow:update
workflow:editor	workflow:publish
secretsProviderConnection:owner	externalSecretsProvider:sync
secretsProviderConnection:owner	externalSecretsProvider:read
secretsProviderConnection:owner	externalSecretsProvider:update
secretsProviderConnection:owner	externalSecretsProvider:delete
secretsProviderConnection:owner	externalSecretsProvider:list
secretsProviderConnection:owner	externalSecret:list
secretsProviderConnection:user	externalSecretsProvider:read
secretsProviderConnection:user	externalSecretsProvider:list
secretsProviderConnection:user	externalSecret:list
global:owner	workflow:import
global:admin	workflow:import
project:admin	workflow:import
project:personalOwner	workflow:import
project:editor	workflow:import
\.


--
-- Data for Name: settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."settings" ("key", "value", "loadOnStartup") FROM stdin;
ui.banners.dismissed	["V1"]	t
features.ldap	{"loginEnabled":false,"loginLabel":"","connectionUrl":"","allowUnauthorizedCerts":false,"connectionSecurity":"none","connectionPort":389,"baseDn":"","bindingAdminDn":"","bindingAdminPassword":"","firstNameAttribute":"","lastNameAttribute":"","emailAttribute":"","loginIdAttribute":"","ldapIdAttribute":"","userFilter":"","synchronizationEnabled":false,"synchronizationInterval":60,"searchPageSize":0,"searchTimeout":60}	t
features.sourceControl.sshKeys	{"encryptedPrivateKey":"U2FsdGVkX19U+gtePqTuEXHohRLjiWe9GVH53jB8Zt3P3QXSjbbB35oZ2yMhNnuH9qvMDN37r0JfZNpLW4j3J4vjY80YQFqC9gP77W0GFMzHDJ5sCRKQz0Bj2DYNFhyEC14tK+BBm90R/bipuLmm6W2UYGgZGFCrLwLeCphtA7/h8yDGk72AdYEALqYTPvhkHXKnGd5XvDC9AilbTptJxMv/qHUaAgUmmQqyZDB+Oan134tWD470Et9bvAMuYc2Is4cq9xuaY8dziRuQOCdKB3lCNJIFoYZy7ayz3+fV79Of+BwNHltGn5eFdT1GWelSIFyaGwZA9mjJsLA4Go4QR0urv0L78M6BjdN5CgPIpMTis7Bbxi8DwKRQdEljAUT6yvQueSC01eoA6dznPlItkKzGRo2DAMdD0dCQkLbs8soMFCNA0taCjzcyaB4gGozw9pxqC86pOFR+ZEnvZcwB1tFqXi97cEYOgbR4SvkXnzXzdcT86PMq3YBr4xNDsVaR7CX5y6hsaO1t+75EpW0vH0gOydwUFDDyvXqza/uFTPz6VY/VdQU3ol/jWBFh+2HX","publicKey":"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEuic/niAC7K3ao2wMQVDrGkhoW94P55zSP2YwOKRl6T n8n deploy key"}	t
features.sourceControl	{"branchName":"main","keyGeneratorType":"ed25519"}	t
userManagement.isInstanceOwnerSetUp	true	t
license.cert	eyJsaWNlbnNlS2V5IjoiLS0tLS1CRUdJTiBMSUNFTlNFIEtFWS0tLS0tXG5EZlJYYThWTzg0VGlPWnpYYjFmbWl0TmovZHZrdmMxL29EV0NnNDhRN0V1R3FJZ1NEWGhTTUR6Y01ZeTVpaWVuXG5HYmkzUlpUWjBIb0dad1NyeU5MdjFRUWFnZXI1UERIZmZlQkRPK05IN3RSZnZpVzk3RU5nUTUza1FzR2tzTGF3XG5TUHY1ejN0Tnk4eDg4YmsrTzROZCtQMzFpQklSdFRTL3BTNWNWUE1qTndPS1ErK3MrNDVoMkFIM1F5eTJPdHpUXG5EQWUydUE0aTN3Rko2Zk95SEdKSmVwWUxKbDBKV2czbjYwSjhoNW85aTZKajBuaFRCSUhNQ1hwVXh3d1pZZXFjXG5tbmtCRUR5aHhNZHhlRGNHU1lkK1J6TU14RHI4bFRYWG5JMjF2bXNod3FIVDJZYmlUbWlxTkIraDkrczRSNjhJXG5JSkxaYnZSNHNOM2RJTlpMVjlIYzdRPT18fFUyRnNkR1ZrWDEvSlp5REpWQ1d3cklBRGs1WnNVVjhKZXBtM3N1XG5aQU9nNzJJWkRkUVFwUmkzeHUrakU2SDNxVHdNeDRGNExuT1J6SndzWW9ua1o0dytZVXFnRXJObS8xb0o0NC9ZXG5aeWRVbnJRbk5WdUliV3hKUHk2MFA3NnJ4Tm9IZTVEaGl2V3pTcy8rak50YW91dXkxSnNpMjhSTGJPZXFHVm9WXG5Pa0pzKzhUNGNCV2U5T2l3Mjd4azFtSElrSStFSnJERjlUVXUrdm16SXNobmptQkNxQzMxMGlqWEcyRG5DRG5nXG5GNHMrVlJIQkt1SGJ2MU1rRDFsdXpXdHlnU0UyNHByM1pvMUkyOTU1V04xdFgrZlE1dkVrNGNPVzJyNWZxUkVqXG5VT2ZMbVhlQ1ZUQUNoZmVjYUVzZmthSjd5U1NRSU16VTBQM2wzaDNmSE1hMGd2TGttek9FVXY2NmFGVFN1c3F3XG5sQTBmMDI3Z1FFZXpjN1VhdFAwU21uWTU2REVFaDBpNEtRaHhrQ2Z1T0NhQXE3VTZ6MENDS3A3VHBrUk9WM3NHXG5ianpVTHMrOGZENm1zbHlLRkNNWDlFOWVKOHpPN1c2NURndEFVd3N6cVRZVlcyNDJTMXdhNy9wdTJ2ZUZjakFZXG5UYzJqMGxJbEJPbGxOZmdKOGk1NXVUaFpTb0YwZDV1UnIrOVdFMElRVkxuRWdxaGNVVXkxNWVBSEE0NW5pUTFnXG44S00zZm43MmpLMHp4WU5RRGNLVmhKZ2hyTU9SaWpMUk5qWHJLK3p1UW8wcEZHTWptZzdZMkpUOC8zT2hubjZQXG5wbHAwVDhWZGpQYUhSUEFySWljR3g4eFV2ZjlhTGxqbWhIVUl5Wm10L2JGRTZnci9NWkVDOVg1QXpzdlFvcm9QXG5Kd3FBWXBpbzQ0elcxK0RWL2VGRTZzRlAzRWNaa080dWFUUmxCdktBTmkwSWtvQWRUaWp3cEFEcGZMQlpxTVVEXG42RWVEdnpHYTd6VmRTTlprbmFnd2NCMzVHdm82Q25RUWVEQWJhZTFPRTlQU0FSMzNWb3RJellxSEliZ0Y2N3k3XG5JUlNndzlLZWdhQTNSdnpOMmJDKzBUdHhnUGZzbzhTTWxCMVNLYkUxRmN3NWJQNDBDemFTSGxUTkdmcER1MDB0XG5ua2hlNVNMbWlwaVByaS9Ec3BpSjk4QUNQWXBtQmlpeVFhZVpqZnhKSm0xclk3YTR0Kyt5UVBtOElPMVIrRldMXG5Bb1dPZlNPd3IxNVUzbkpIT2xIUjFvYVdNdGt0L2lyNmhLRjd4Qjk3bzFFeWx1M2ZQT1pxREhBaDRqQ1lQaXdRXG5QUnRsMzdaUXRtb2JVTWcvU2RXYVJqS2w5RDZCK0hZN0xVK2VhbFNqaVkydnBuTEhuazMrRUdTcHlwRXpYQUFIXG5xcmhkaU1wWlBiTlVpY0FZSHcyKzc3bEFhTlByMUdWeTRiUUt5OTBSUG0xL0hKUFMrSWsvKytoeFB6bkZDODJCXG4rMWM3MWF0cVJiTTV3VnJFVXZCZ1A5Y0VEOFU3YzNsV0M3SkJURlJ1bHVjNDMvdkcxaDlGUEsvNndjM3pHQWFOXG40OFhuemY3OG4zd1dEY3VncFhKQlh1Y2ZmQlFJN2NYZi9ldElTUFRYNGVFVjYwWWRZZnFoK1VubmNIbTk2ZHBsXG43QVZxcWQ4Zkx4MGRXaTFPdjAxV2pYd2dsVTNkbWpVUjlRNzFNSjVnOVpqV0Y3QmtwaFR6eS9qdHk0M2Q2bWJyXG40M2hlTms0VU5oLzdOWUg2OVhlTlFPc1pHcmVBcjB0S3dqWitUSzQvNkJLN3dkRGxwWDFuMnpoOVRZRmhFeTdHXG5VQ0RoWGVJQ29LeDlySXBzYW1oZmR4RjZSazV2VWpKVUgvVGtxYWprVjU1dUJXalI3WnBzUjRpalc1dFROQnU5XG5CNnFoTEEvNTluWnp6dHpxVDd2KzVYcXoralpwMHQ4RExRL0dYakR1YjhkSjRuOE1kSUE5b1Zsc010NVhGL0dZXG53L2NQZ3FVSTZkcWU3TFBUZ2ZXZXBwUkJyek91bXBFRVdjN3M5bnhyemp5cUI3VEtOMlBJVkJHODkySjBpb1ZLXG5qazdMQ1Q0Tjk4OWREV2xpK3hjWkFnSHZ3SlVVZ0Z6OG1NQS9kcUwxTG9heFFiNm9rbmJ3RU55eENtQktoZWt2XG45V0xuWVN2TG1HVml3QnpYSHpTWTF0cDMrV1Y5clZuUFROMFNqTHc1S2kzbzAzelFsQ05jZXhPM2pNS21xZ1FiXG5XUkV2aVhmczI3bFJVdWxNTjYvR0J1V0VOWTJyd1J5dG12d1c0Z2Q1bUNQRE5pNzY0ZWE4VDZ0THZyUDVPK0lLXG4wSFRhVU9NNUIxMU5RclJsL3lVY3ZSU1c2ZnhmZXNwTGpDTDBoSUFMdDNiOHMzK3JzcGN1WkMzQUFlRmhvRjV5XG5FVkhXamFBTlJwa3pKVXNUYlJNVDVtbndUTjIweWkvWVpBbG11cU9xUEg3a3UxRkJ5Q3VRMTU1V3RZdGNreW1aXG5sNGU5b0sycUZuOFBIMXY1eWJDTG55TnlNaFJqRm9KTWJPSUZYYTl1UDR1b3FUSlJBSXgvb3M4c0RFUituaDI2XG5lTVpqR3dsNG01STd3bnQ3UjBkT1BWQmMyRUxxR1VINkp4dE5naW5rT0syTTNnMFdsT2xjOTZZOE1RdHpodHMxXG5RNDFzQ3BQc3NPbVFxdFNPOGdrbXFRYm9Wdm82dkw2YU9lNmozQUNNSDl2cDhrSWhkalU1Q3lheS9JU1BRdkNBXG5EMGtZOXJodVBidWd6cU50amw3YzU2cUFkaXF0UGRKY1NSbjFQcWxuY2VINTNBcEJmNXBLY1dnOHg0ZmljQ1kyXG4yWGRXbUhqaFF0aEh3M1RaRjlBMERERlFiaGFjK0h5UmlqRHQrRWZxeEM4ZUwweE45RUJsTnBNOGQzUndzY3RUXG4xeENXUmdrUmNyZjdEYXptYmw3Q3JaOElrT2p5NHBoZDlNRGsxWlZ2RmxKR1VrbHRJNk1HV3R1OHdVcVNHMEg0XG5qRGRpbzhYazdpeXhHOEVkcndibktjV2c3RGU4aCtVWDVIbDRnaUVTWjFxZ0VWcXc9PXx8TStwZnBCd0Fsd3ZQXG5iMFdQN2doVWMwTFNKdTFuNmgzSnN5UHpyWS9ubDRWYjdRQVArdjVnejdBdUE4Zng2RWhBQTd6ZnJCeUJldTlXXG4wNWh2WXh0RFB1T01CeXpIbGQwVUtiRUp3b2l5TVAyUVg1by9Sa29QMDRBYVFmNlhXWjNrNGJvNFFpM2laelZkXG5STDBKd2xRU1MxQzFFNjNvUmtEaU9sRExibERJNTdGMmJZbjNQc1k1SVR6N1M5NEFnTnpzWkF5WGcyMjlVeE5PXG5jU1YzRHI5ZGJ1RVhJT3FTSHkwcHdOSWxKTUkwYUIzM3dra09WazhRa2dGUTI0VXI1d3FmNXNKS1ZBTm00bmphXG41bnMvRUdoczMwY1VOTWF4SjdWYnl6TUl0TFFYV2ZkU2pEZEFrRzRVNVRETUVrMkViaWlkc2s3NjQ5elMyemFTXG42MVl6QW9mQm1BPT1cbi0tLS0tRU5EIExJQ0VOU0UgS0VZLS0tLS0iLCJ4NTA5IjoiLS0tLS1CRUdJTiBDRVJUSUZJQ0FURS0tLS0tXG5NSUlFRERDQ0FmUUNDUUNxZzJvRFQ4MHh3akFOQmdrcWhraUc5dzBCQVFVRkFEQklNUXN3Q1FZRFZRUUdFd0pFXG5SVEVQTUEwR0ExVUVDQXdHUW1WeWJHbHVNUTh3RFFZRFZRUUhEQVpDWlhKc2FXNHhGekFWQmdOVkJBTU1EbXhwXG5ZMlZ1YzJVdWJqaHVMbWx2TUI0WERUSXlNRFl5TkRBME1UQTBNRm9YRFRJek1EWXlOREEwTVRBME1Gb3dTREVMXG5NQWtHQTFVRUJoTUNSRVV4RHpBTkJnTlZCQWdNQmtKbGNteHBiakVQTUEwR0ExVUVCd3dHUW1WeWJHbHVNUmN3XG5GUVlEVlFRRERBNXNhV05sYm5ObExtNDRiaTVwYnpDQ0FTSXdEUVlKS29aSWh2Y05BUUVCQlFBRGdnRVBBRENDXG5BUW9DZ2dFQkFNQk0wNVhCNDRnNXhmbUNMd2RwVVR3QVQ4K0NCa3lMS0ZzZXprRDVLLzZXaGFYL1hyc2QvUWQwXG4yMEo3d2w1V2RIVTRjVkJtRlJqVndWemtsQ0syeVlKaThtang4c1hzR3E5UTFsYlVlTUtmVjlkc2dmdWhubEFTXG50blFaZ2x1Z09uRjJGZ1JoWGIvakswdHhUb2FvK2JORTZyNGdJRXpwa3RITEJUWXZ2aXVKbXJlZjdXYlBSdDRJXG5uZDlEN2xoeWJlYnloVjdrdXpqUUEvcFBLSFRGczhNVEhaOGhZVXhSeXJwbTMrTVl6UUQrYmpBMlUxRkljdGFVXG53UVhZV2FON3QydVR3Q3Q5ekFLc21ZL1dlT2J2bDNUWk41T05MQXp5V0dDdWxtNWN3S1IzeGJsQlp6WG5CNmdzXG5Pbk4yT0FkU3RjelRWQ3ljbThwY0ZVcnl0S1NLa0dFQ0F3RUFBVEFOQmdrcWhraUc5dzBCQVFVRkFBT0NBZ0VBXG5sSjAxd2NuMXZqWFhDSHVvaTdSMERKMWxseDErZGFmcXlFcVBBMjdKdStMWG1WVkdYUW9yUzFiOHhqVXFVa2NaXG5UQndiV0ZPNXo1ZFptTnZuYnlqYXptKzZvT2cwUE1hWXhoNlRGd3NJMlBPYmM3YkZ2MmVheXdQdC8xQ3BuYzQwXG5xVU1oZnZSeC9HQ1pQQ1d6My8yUlBKV1g5alFEU0hYQ1hxOEJXK0kvM2N1TERaeVkzZkVZQkIwcDNEdlZtYWQ2XG42V0hRYVVyaU4wL0xxeVNPcC9MWmdsbC90MDI5Z1dWdDA1WmliR29LK2NWaFpFY3NMY1VJaHJqMnVGR0ZkM0ltXG5KTGcxSktKN2pLU0JVUU9kSU1EdnNGVUY3WWRNdk11ckNZQTJzT05OOENaK0k1eFFWMUtTOWV2R0hNNWZtd2dTXG5PUEZ2UHp0RENpMC8xdVc5dE9nSHBvcnVvZGFjdCtFWk5rQVRYQ3ZaaXUydy9xdEtSSkY0VTRJVEVtNWFXMGt3XG42enVDOHh5SWt0N3ZoZHM0OFV1UlNHSDlqSnJBZW1sRWl6dEdJTGhHRHF6UUdZYmxoVVFGR01iQmI3amhlTHlDXG5MSjFXT0c2MkYxc3B4Q0tCekVXNXg2cFIxelQxbWhFZ2Q0TWtMYTZ6UFRwYWNyZDk1QWd4YUdLRUxhMVJXU0ZwXG5NdmRoR2s0TnY3aG5iOHIrQnVNUkM2aWVkUE1DelhxL001MGNOOEFnOGJ3K0oxYUZvKzBFSzJoV0phN2tpRStzXG45R3ZGalNkekNGbFVQaEtra1Vaa1NvNWFPdGNRcTdKdTZrV0JoTG9GWUtncHJscDFRVkIwc0daQTZvNkR0cWphXG5HNy9SazZ2YmFZOHdzTllLMnpCWFRUOG5laDVab1JaL1BKTFV0RUV0YzdZPVxuLS0tLS1FTkQgQ0VSVElGSUNBVEUtLS0tLSJ9	f
\.


--
-- Data for Name: shared_credentials; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."shared_credentials" ("credentialsId", "projectId", "role", "createdAt", "updatedAt") FROM stdin;
9Qx0CIRLtjpjldsO	8Fybg8ceT48vNqp5	credential:owner	2026-06-07 11:43:08.273+00	2026-06-07 11:43:08.273+00
elo2eQjxr4P3U0bF	8Fybg8ceT48vNqp5	credential:owner	2026-06-07 11:48:08.683+00	2026-06-07 11:48:08.683+00
uAkEs9yTUzBlu1QW	8Fybg8ceT48vNqp5	credential:owner	2026-06-07 11:52:56.049+00	2026-06-07 11:52:56.049+00
fUECGpLbj1OlPDvm	8Fybg8ceT48vNqp5	credential:owner	2026-06-07 11:54:39.789+00	2026-06-07 11:54:39.789+00
hkKOvXPiF0W8O080	8Fybg8ceT48vNqp5	credential:owner	2026-07-05 09:31:59.618+00	2026-07-05 09:31:59.618+00
J1PWvKX9zqRVAbHp	8Fybg8ceT48vNqp5	credential:owner	2026-07-05 10:33:22.622+00	2026-07-05 10:33:22.622+00
\.


--
-- Data for Name: shared_workflow; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."shared_workflow" ("workflowId", "projectId", "role", "createdAt", "updatedAt") FROM stdin;
EIrYIju8zyVjusBb	8Fybg8ceT48vNqp5	workflow:owner	2026-06-07 05:19:12.407+00	2026-06-07 05:19:12.407+00
\.


--
-- Data for Name: test_run; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."test_run" ("id", "workflowId", "status", "errorCode", "errorDetails", "runAt", "completedAt", "metrics", "createdAt", "updatedAt", "runningInstanceId", "cancelRequested", "workflowVersionId", "evaluationConfigId", "evaluationConfigSnapshot", "collectionId") FROM stdin;
\.


--
-- Data for Name: test_case_execution; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."test_case_execution" ("id", "testRunId", "executionId", "status", "runAt", "completedAt", "errorCode", "errorDetails", "metrics", "createdAt", "updatedAt", "inputs", "outputs", "runIndex") FROM stdin;
\.


--
-- Data for Name: token_exchange_jti; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."token_exchange_jti" ("jti", "expiresAt", "createdAt") FROM stdin;
\.


--
-- Data for Name: trusted_key_source; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."trusted_key_source" ("id", "type", "config", "status", "lastError", "lastRefreshedAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: trusted_key; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."trusted_key" ("sourceId", "kid", "data", "createdAt") FROM stdin;
\.


--
-- Data for Name: user_api_keys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."user_api_keys" ("id", "userId", "label", "apiKey", "createdAt", "updatedAt", "scopes", "audience", "lastUsedAt") FROM stdin;
\.


--
-- Data for Name: user_favorites; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."user_favorites" ("id", "userId", "resourceId", "resourceType") FROM stdin;
\.


--
-- Data for Name: variables; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."variables" ("key", "type", "value", "id", "projectId") FROM stdin;
\.


--
-- Data for Name: webhook_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."webhook_entity" ("webhookPath", "method", "node", "webhookId", "pathLength", "workflowId") FROM stdin;
\.


--
-- Data for Name: workflow_builder_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_builder_session" ("id", "workflowId", "userId", "messages", "previousSummary", "createdAt", "updatedAt", "activeVersionCardId", "resumeAfterRestoreMessageId") FROM stdin;
\.


--
-- Data for Name: workflow_dependency; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_dependency" ("id", "workflowId", "workflowVersionId", "dependencyType", "dependencyKey", "dependencyInfo", "indexVersionId", "createdAt", "publishedVersionId") FROM stdin;
2287	EIrYIju8zyVjusBb	218	nodeType	n8n-nodes-base.googleSheets	{"nodeId":"d5222e1a-fa25-487e-86f0-4381fae2071b","nodeVersion":4.7}	1	2026-07-05 11:13:34.155+00	\N
2288	EIrYIju8zyVjusBb	218	credentialId	elo2eQjxr4P3U0bF	{"nodeId":"d5222e1a-fa25-487e-86f0-4381fae2071b","nodeVersion":4.7}	1	2026-07-05 11:13:34.155+00	\N
2289	EIrYIju8zyVjusBb	218	nodeType	n8n-nodes-base.code	{"nodeId":"4e55738e-7c87-45ff-a4ba-ef052e2031d4","nodeVersion":2}	1	2026-07-05 11:13:34.155+00	\N
2290	EIrYIju8zyVjusBb	218	nodeType	n8n-nodes-base.googleSheets	{"nodeId":"49759ade-221a-4ac2-86bc-bbced2dc97b2","nodeVersion":4.7}	1	2026-07-05 11:13:34.155+00	\N
2291	EIrYIju8zyVjusBb	218	credentialId	elo2eQjxr4P3U0bF	{"nodeId":"49759ade-221a-4ac2-86bc-bbced2dc97b2","nodeVersion":4.7}	1	2026-07-05 11:13:34.155+00	\N
2292	EIrYIju8zyVjusBb	218	nodeType	n8n-nodes-base.webhook	{"nodeId":"d7bd9fb5-6b40-4e94-8531-041b5ece0e0c","nodeVersion":2.1}	1	2026-07-05 11:13:34.155+00	\N
2293	EIrYIju8zyVjusBb	218	webhookPath	f22d46a8-1f5c-45cd-ac06-11739001ff3f	{"nodeId":"d7bd9fb5-6b40-4e94-8531-041b5ece0e0c","nodeVersion":2.1}	1	2026-07-05 11:13:34.155+00	\N
2294	EIrYIju8zyVjusBb	218	nodeType	n8n-nodes-base.gmail	{"nodeId":"2678d16d-7a78-43b5-b460-26abc4303f65","nodeVersion":2.2}	1	2026-07-05 11:13:34.155+00	\N
2295	EIrYIju8zyVjusBb	218	credentialId	9Qx0CIRLtjpjldsO	{"nodeId":"2678d16d-7a78-43b5-b460-26abc4303f65","nodeVersion":2.2}	1	2026-07-05 11:13:34.155+00	\N
2296	EIrYIju8zyVjusBb	218	nodeType	n8n-nodes-base.gmail	{"nodeId":"e502ff93-e805-4d78-8a5a-94a1d3ff157a","nodeVersion":2.2}	1	2026-07-05 11:13:34.155+00	\N
2297	EIrYIju8zyVjusBb	218	credentialId	9Qx0CIRLtjpjldsO	{"nodeId":"e502ff93-e805-4d78-8a5a-94a1d3ff157a","nodeVersion":2.2}	1	2026-07-05 11:13:34.155+00	\N
2298	EIrYIju8zyVjusBb	218	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"c4cca278-d0d8-4292-be26-83f8b1227575","nodeVersion":4.4}	1	2026-07-05 11:13:34.155+00	\N
2299	EIrYIju8zyVjusBb	218	credentialId	J1PWvKX9zqRVAbHp	{"nodeId":"c4cca278-d0d8-4292-be26-83f8b1227575","nodeVersion":4.4}	1	2026-07-05 11:13:34.155+00	\N
\.


--
-- Data for Name: workflow_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_history" ("versionId", "workflowId", "authors", "createdAt", "updatedAt", "nodes", "connections", "name", "autosaved", "description", "nodeGroups") FROM stdin;
15394333-7683-4cee-9f34-d9348d0b151d	EIrYIju8zyVjusBb	James Sairus Alegarbes	2026-07-05 11:13:32.715+00	2026-07-05 11:13:32.715+00	[{"parameters":{"documentId":{"__rl":true,"value":"1Dqae8bItRNf48kWj7ZpR8YRy-IGttra5AwiiL7qRDu8","mode":"list","cachedResultName":"Patient form","cachedResultUrl":"https://docs.google.com/spreadsheets/d/1Dqae8bItRNf48kWj7ZpR8YRy-IGttra5AwiiL7qRDu8/edit?usp=drivesdk"},"sheetName":{"__rl":true,"value":"gid=0","mode":"list","cachedResultName":"Sheet1","cachedResultUrl":"https://docs.google.com/spreadsheets/d/1Dqae8bItRNf48kWj7ZpR8YRy-IGttra5AwiiL7qRDu8/edit#gid=0"},"filtersUI":{"values":[]},"options":{"returnFirstMatch":false}},"type":"n8n-nodes-base.googleSheets","typeVersion":4.7,"position":[176,0],"id":"d5222e1a-fa25-487e-86f0-4381fae2071b","name":"save raw submission","alwaysOutputData":false,"credentials":{"googleSheetsOAuth2Api":{"id":"elo2eQjxr4P3U0bF","name":"Google Sheets account"}}},{"parameters":{"jsCode":"// 1. Safely pull the Jotform data from your original Webhook trigger node\\nconst webhookItem = $('Booking Form').item;\\nconst prettyString = webhookItem.json.body.pretty || \\"\\";\\n\\n// 2. Extract fields from the Jotform string using precise regex\\nconst nameMatch = prettyString.match(/Full Name:(.*?), Age:/);\\nconst ageMatch = prettyString.match(/Age:(.*?), Gender:/);\\nconst genderMatch = prettyString.match(/Gender:(.*?), Phone Number:/);\\nconst phoneMatch = prettyString.match(/Phone Number:(.*?), Gmail Address:/);\\nconst emailMatch = prettyString.match(/Gmail Address:(.*?), Book Appointment:/);\\nconst appointmentMatch = prettyString.match(/Book Appointment:(.*)$/);\\n\\n// --- The Fixed Name Logic ---\\nconst rawFullName = nameMatch ? nameMatch[1].trim() : \\"Unknown\\";\\n\\n// Look inside the text chunk for Jotform's internal sub-splitter (e.g., James Sairus is sent as First and Last)\\n// Jotform usually formats the name string as \\"Firstname Lastname\\" inside pretty, but if they input multiple names,\\n// let's use a smarter boundary rule or read the raw split.\\nlet firstName = rawFullName;\\nlet lastName = \\"\\";\\n\\nconst lastSpaceIndex = rawFullName.lastIndexOf(\\" \\");\\nif (lastSpaceIndex !== -1) {\\n  firstName = rawFullName.substring(0, lastSpaceIndex).trim();\\n  lastName = rawFullName.substring(lastSpaceIndex).trim();\\n}\\n\\n// If Jotform passes it with a comma format natively in rawRequest, we can fallback, \\n// but splitting at the LAST space ensures \\"First Second\\" stays together, and \\"Third\\" becomes the Last Name.\\n// -----------------------------\\n\\nconst appointmentDateStr = appointmentMatch ? appointmentMatch[1].trim() : \\"\\";\\n\\n// 3. Craft your custom prompt for the Groq Llama node coming up next\\nconst aiPrompt = `Write a short, warm, professional confirmation message for ${rawFullName} who requested a dental appointment at ${appointmentDateStr}. Mention that their appointment is currently pending confirmation from our team. Keep it under 3 sentences. the sincerely yours is the name of the clinic which is Dental Clinic`;\\n\\n// 4. Send the structured data downstream to the Append Row node\\nreturn [\\n  {\\n    json: {\\n      firstName,\\n      lastName,\\n      fullName: rawFullName,\\n      age: ageMatch ? ageMatch[1].trim() : \\"\\",\\n      gender: genderMatch ? genderMatch[1].trim() : \\"\\",\\n      phone: phoneMatch ? phoneMatch[1].trim() : \\"\\",\\n      email: emailMatch ? emailMatch[1].trim() : \\"\\",\\n      appointmentDate: appointmentDateStr,\\n      status: \\"Pending Approval\\",\\n      llamaPrompt: aiPrompt\\n    }\\n  }\\n];"},"type":"n8n-nodes-base.code","typeVersion":2,"position":[336,0],"id":"4e55738e-7c87-45ff-a4ba-ef052e2031d4","name":"change status to pending"},{"parameters":{"operation":"append","documentId":{"__rl":true,"value":"1Dqae8bItRNf48kWj7ZpR8YRy-IGttra5AwiiL7qRDu8","mode":"list","cachedResultName":"Patient form","cachedResultUrl":"https://docs.google.com/spreadsheets/d/1Dqae8bItRNf48kWj7ZpR8YRy-IGttra5AwiiL7qRDu8/edit?usp=drivesdk"},"sheetName":{"__rl":true,"value":"gid=0","mode":"list","cachedResultName":"Sheet1","cachedResultUrl":"https://docs.google.com/spreadsheets/d/1Dqae8bItRNf48kWj7ZpR8YRy-IGttra5AwiiL7qRDu8/edit#gid=0"},"columns":{"mappingMode":"defineBelow","value":{"First Name":"={{ $json.firstName }}","Last Name":"={{ $json.lastName }}","Age":"={{ $json.age }}","Gender":"={{ $json.gender }}","Phone Number":"={{ $json.phone }}","Email":"={{ $json.email }}","Appointment Date & Time":"={{ $json.appointmentDate }}","Status":"={{ $json.status }}"},"matchingColumns":[],"schema":[{"id":"First Name","displayName":"First Name","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Last Name","displayName":"Last Name","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Age","displayName":"Age","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Gender","displayName":"Gender","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Phone Number","displayName":"Phone Number","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Email","displayName":"Email","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Appointment Date & Time","displayName":"Appointment Date & Time","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true},{"id":"Status","displayName":"Status","required":false,"defaultMatch":false,"display":true,"type":"string","canBeUsedToMatch":true}],"attemptToConvertTypes":false,"convertFieldsToString":false},"options":{}},"type":"n8n-nodes-base.googleSheets","typeVersion":4.7,"position":[496,0],"id":"49759ade-221a-4ac2-86bc-bbced2dc97b2","name":"booking pendings","credentials":{"googleSheetsOAuth2Api":{"id":"elo2eQjxr4P3U0bF","name":"Google Sheets account"}}},{"parameters":{"httpMethod":"POST","path":"f22d46a8-1f5c-45cd-ac06-11739001ff3f","options":{}},"type":"n8n-nodes-base.webhook","typeVersion":2.1,"position":[0,0],"id":"d7bd9fb5-6b40-4e94-8531-041b5ece0e0c","name":"Booking Form","webhookId":"f22d46a8-1f5c-45cd-ac06-11739001ff3f","alwaysOutputData":false},{"parameters":{"sendTo":"={{ $('booking pendings').item.json.Email }}","subject":"Dental Appointment Received!","message":"={{ $json.choices[0].message.content }}","options":{"appendAttribution":true}},"type":"n8n-nodes-base.gmail","typeVersion":2.2,"position":[832,0],"id":"2678d16d-7a78-43b5-b460-26abc4303f65","name":"Send to Patient","webhookId":"c1e4b3e2-9093-4466-8e3d-e6ffcbd6aae2","credentials":{"gmailOAuth2":{"id":"9Qx0CIRLtjpjldsO","name":"Gmail account"}}},{"parameters":{"options":{}},"type":"n8n-nodes-base.gmail","typeVersion":2.2,"position":[992,0],"id":"e502ff93-e805-4d78-8a5a-94a1d3ff157a","name":"Send to Doctor for approval","webhookId":"3fa81423-77d6-4b46-995e-90e45f6117b9","credentials":{"gmailOAuth2":{"id":"9Qx0CIRLtjpjldsO","name":"Gmail account"}}},{"parameters":{"method":"POST","url":"https://api.groq.com/openai/v1/chat/completions","authentication":"genericCredentialType","genericAuthType":"httpHeaderAuth","sendBody":true,"specifyBody":"json","jsonBody":"={\\n  \\"model\\": \\"llama-3.1-8b-instant\\",\\n  \\"messages\\": [\\n    {\\n      \\"role\\": \\"user\\",\\n      \\"content\\": \\"{{ $('change status to pending').item.json.llamaPrompt }}\\"\\n    }\\n  ]\\n}","options":{}},"type":"n8n-nodes-base.httpRequest","typeVersion":4.4,"position":[656,0],"id":"c4cca278-d0d8-4292-be26-83f8b1227575","name":"groq Prompt","credentials":{"httpHeaderAuth":{"id":"J1PWvKX9zqRVAbHp","name":"Header Auth account"}}}]	{"save raw submission":{"main":[[{"node":"change status to pending","type":"main","index":0}]]},"change status to pending":{"main":[[{"node":"booking pendings","type":"main","index":0}]]},"booking pendings":{"main":[[{"node":"groq Prompt","type":"main","index":0}]]},"Booking Form":{"main":[[{"node":"save raw submission","type":"main","index":0}]]},"Send to Patient":{"main":[[{"node":"Send to Doctor for approval","type":"main","index":0}]]},"groq Prompt":{"main":[[{"node":"Send to Patient","type":"main","index":0}]]}}	\N	t	\N	[]
\.


--
-- Data for Name: workflow_publication_outbox; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_publication_outbox" ("id", "workflowId", "publishedVersionId", "status", "errorMessage", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: workflow_publish_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_publish_history" ("id", "workflowId", "versionId", "event", "userId", "createdAt") FROM stdin;
\.


--
-- Data for Name: workflow_published_version; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_published_version" ("workflowId", "publishedVersionId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: workflow_statistics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_statistics" ("count", "latestEvent", "name", "workflowId", "rootCount", "id", "workflowName") FROM stdin;
1	2026-07-05 08:23:08.558+00	data_loaded	EIrYIju8zyVjusBb	1	3	\N
7	2026-07-05 11:02:20.782+00	manual_error	EIrYIju8zyVjusBb	0	15	AI Social Media
21	2026-07-05 11:06:43.308+00	manual_success	EIrYIju8zyVjusBb	0	1	AI Social Media
\.


--
-- Data for Name: workflows_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflows_tags" ("workflowId", "tagId") FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."buckets" ("id", "name", "owner", "created_at", "updated_at", "public", "avif_autodetection", "file_size_limit", "allowed_mime_types", "owner_id", "type") FROM stdin;
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."buckets_analytics" ("name", "type", "format", "created_at", "updated_at", "id", "deleted_at") FROM stdin;
\.


--
-- Data for Name: buckets_vectors; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."buckets_vectors" ("id", "type", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."objects" ("id", "bucket_id", "name", "owner", "created_at", "updated_at", "last_accessed_at", "metadata", "version", "owner_id", "user_metadata") FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."s3_multipart_uploads" ("id", "in_progress_size", "upload_signature", "bucket_id", "key", "version", "owner_id", "created_at", "user_metadata", "metadata") FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."s3_multipart_uploads_parts" ("id", "upload_id", "size", "part_number", "bucket_id", "key", "etag", "owner_id", "version", "created_at") FROM stdin;
\.


--
-- Data for Name: vector_indexes; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."vector_indexes" ("id", "name", "bucket_id", "data_type", "dimension", "distance_metric", "metadata_configuration", "created_at", "updated_at") FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('"auth"."refresh_tokens_id_seq"', 1, false);


--
-- Name: auth_provider_sync_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."auth_provider_sync_history_id_seq"', 1, false);


--
-- Name: credential_dependency_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."credential_dependency_id_seq"', 1, false);


--
-- Name: execution_annotations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."execution_annotations_id_seq"', 1, false);


--
-- Name: execution_entity_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."execution_entity_id_seq"', 28, true);


--
-- Name: execution_metadata_temp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."execution_metadata_temp_id_seq"', 1, false);


--
-- Name: insights_by_period_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."insights_by_period_id_seq"', 1, false);


--
-- Name: insights_metadata_metaId_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."insights_metadata_metaId_seq"', 1, false);


--
-- Name: insights_raw_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."insights_raw_id_seq"', 1, false);


--
-- Name: instance_version_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."instance_version_history_id_seq"', 2, true);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."migrations_id_seq"', 199, true);


--
-- Name: oauth_user_consents_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."oauth_user_consents_id_seq"', 1, false);


--
-- Name: secrets_provider_connection_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."secrets_provider_connection_id_seq"', 1, false);


--
-- Name: user_favorites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."user_favorites_id_seq"', 1, false);


--
-- Name: workflow_dependency_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."workflow_dependency_id_seq"', 2299, true);


--
-- Name: workflow_publication_outbox_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."workflow_publication_outbox_id_seq"', 1, false);


--
-- Name: workflow_publish_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."workflow_publish_history_id_seq"', 1, false);


--
-- Name: workflow_statistics_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."workflow_statistics_id_seq"', 29, true);


--
-- PostgreSQL database dump complete
--

-- \unrestrict EgfYoqrhGcEkAlLrzTbd5p398jF6nBAcZiRmIhD0V7RcfPqL1Es3scHeqlKlvbk

RESET ALL;
