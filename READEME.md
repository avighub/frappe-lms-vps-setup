### Clone the Repository
This repo contains all the scripts to setup Frappe LMS on VPS or Local
- `git clone https://github.com/avighub/frappe-lms-vps-setup.git`

### DNS setup (must be correct first)
- Add DNS record for a subdomain
  - Type: A, Name: learn, Value: <VPS Public IP>,TTL: Auto / 300
- Add the subdomain to traefik router to issue TLS certificate
- Ping to verify : `ping learn.<domain-name>`, should return the public IP

### Deployment model
- Use official frappe/bench images
- Easier upgrades
- Well-documented
- Best for LMS

### Docker + Frappe architecture
	•	Oracle Cloud VPS
	•	Traefik as edge router
	•	HTTPS handled globally
	•	Frappe LMS behind Traefik
	•	No exposed ports
	•	No Alpine images
	•	Persistent volumes
	•	No auto re-initialization

This is production-grade.

### Oracle Cloud Free tier Limitations
- What this VM can handle
	•	✅ Small production LMS
	•	✅ Low concurrent users (≈ 5–15 active)
	•	✅ External video hosting (YouTube/Vimeo)
	•	✅ Light admin usage
- Upgrade to 2 OCPU / 4 GB RAM in future when load increases
  - Oracle paid tier
  - DigitalOcean
  - Hetzner
  - AWS t3.small+

### Directory structure
Keep LMS isolated from existing apps
- Create separate app directory inside websites if does not exist : `mkdir ~/apps/websites/frappe-lms`

### Create Frappe docker-compose inside website directory
- `cd ~/apps/websites/frappe-lms`
- Run the Docker file: `docker compose up -d`
- This will:
	•	Start MariaDB
	•	Start Redis
	•	Start backend (no site yet)

### Create a site (ONE-TIME setup, DO NOT RERUN )
- Run : `docker compose -f docker-compose.yml -f docker-compose.init.yml run --rm frappe-init`
  
### Restart Frappe LMS if any changes
- Scenario 1: When There is an update for Frappe LMS
  -  `docker compose pull`
  - `docker compose up -d`    
- Scenario 2: If there is a Change in configuration (Traefik, env vars, memory)
  - `docker compose up -d`


### Video Hosting Options
- Option A — YouTube (Unlisted)
  - Cons:
	•	No strict content ownership
	•	Users can share unlisted links (not secure)
	•	Not ideal for paid/private courses

- Option B — Vimeo (Pro / Business)
  - cons
    - 	•	Monthly cost
	•	Bandwidth limits depending on plan
- Option C — Cloud Storage + CDN

Examples:
	•	S3 + CloudFront
	•	Cloudflare Stream
	•	Supabase Storage + CDN

Pros
	•	Fully controlled
	•	Can tailor storage/streaming
	•	No public discoverability

Cons
	•	Costs come with bandwidth
	•	Slightly more setup
	•	You must integrate signed URLs / auth

Best For
	•	Large scale video usage
	•	Paid/enterprise LMS
	•	Security-oriented

Billing surprises if traffic spikes
	•	You manage auth + delivery