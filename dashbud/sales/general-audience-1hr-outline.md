# General Audience Presentation — 1 Hour Outline
_For SMB groups, accelerator cohorts, and similar audiences._

---

## 1. AUDIENCE ENGAGEMENT (5 min)

### Question 1: What tools do you use for data?
"Before we start — let's get a sense of how you're working with data today. Quick show of hands or just shout it out."

- **Spreadsheets** — Excel, Google Sheets
- **Application dashboards/reports** — QuickBooks, Google Analytics, Meta Ads, Shopify, your CRM, others?
- **BI/analysis platforms** — Tableau, Power BI, Looker
- **AI-based workflows** — Claude, ChatGPT, Gemini
- **Code** — Python, Jupyter Notebooks, R

### Question 2: What do you use them for?
"And what are you tracking?"

- Sales, revenue, pipeline
- Expenses, budgets, profitability
- Marketing performance, attribution
- Operations, inventory, fulfillment
- Customer behavior, retention
- Compliance, reporting to stakeholders

### Question 3: How often?
"How often do you need this? Is this a monthly board meeting thing, or are you in it every day?"

- Multiple times per day
- Daily
- Weekly
- Monthly / quarterly
- "When someone asks me for a number"

_Use the responses to tailor the demo emphasis. Note which tools they mention — you'll reference them later._

---

## 2. THE PROBLEM: WHY DASHBUD EXISTS (5 min)

### Slide: Data is valuable. Getting answers from it is painful.

Every business runs on data. You already have it — in your ERP, your spreadsheets, your SaaS platforms, your databases. The problem isn't having data. The problem is turning it into answers you can act on.

That's time-consuming because of technical and logistical challenges: getting the data you need, into the shape you need it in, and running the analysis.

### Slide: Every approach has trade-offs

| How you do it today | What's good | What's painful |
|---|---|---|
| **SaaS app dashboards** (QuickBooks, GA, etc.) | Built in, no setup | Clunky, siloed, can't cross data sources |
| **BI tools** (Power BI, Tableau, Looker) | Powerful, enterprise-grade | Finicky, hard to learn, expensive, need a data team |
| **Spreadsheets & notebooks** (Excel, Python) | Flexible, you control it | Fragile, time-consuming to update, hard to share |
| **AI workflows** (Claude, ChatGPT) | Fast for one-offs, surprisingly capable | Don't scale, you become the infrastructure |

### Slide: The AI workflow trap — "Fryin' Chickens in the Barnyard"

_This is the FAQ content, adapted for a slide:_

You can absolutely build a reporting workflow in Claude or ChatGPT. Get it to write you a Python script, hook it up to a cron job, pipe the output to email. It works!

The question is: what happens next?

- Who else on your team can modify that script?
- What happens when the CEO wants to filter by region themselves?
- What happens when you hire someone new who needs different access?
- What happens when the source data changes and the script breaks at 2am?

**You can build yourself a report. But now you're the data team, the DevOps team, and the support desk.**

---

## 3. WHERE DASHBUD FITS (5 min)

### Slide: AI-powered analytics for all your data

Dashbud is built for small-to-mid-scale businesses that have real data but don't have — and don't want to hire — a data team.

### Slide: Start small, grow with you

**Start with one analysis or a few one-off reports.**
Upload a spreadsheet, ask a question, get a chart. That's it. Five minutes from signup to your first insight.

**Share your work — easily and for free.**
Built a report your boss needs to see? Share it. Read-only dashboard access is free. Your stakeholders don't need to learn the tool — they just see the results.

**As your data needs expand, Dashbud grows with you.**
Add more data sources. Build workspaces for different teams. Clone a data model for a new project without starting over. Dashbud makes it easy to maintain an organized set of data where everyone has the right access.

**Non-technical people get real answers.**
Dashbud's semantic modeling means the AI understands your business context — what your columns mean, how your data relates, what the rules are. Anyone can ask questions in plain English and get accurate, trustworthy answers.

### Slide: The dream outcome
_[Hormozi framework — dream outcome / perceived likelihood / low effort / fast time]_

| | The pain today | With Dashbud |
|---|---|---|
| **The outcome** | Monthly fire drill to produce reports. Spreadsheet jockey. Waiting for the analyst. | Your team gets the reports they need. You stop being the bottleneck. |
| **How likely?** | You've tried tools before. They got shelved. | Works with your actual data from day one. No warehouse, no migration. |
| **How hard?** | Learn Power BI? Hire a data team? Build a data lake? | Upload a file or connect a database. Model through conversation. |
| **How fast?** | Six-month implementation. Months of training. | Most teams are up and running in days. |

### Slide: What you're NOT giving up

- You're NOT replacing your ERP, CRM, or any existing system
- You're NOT learning SQL or a new query language
- You're NOT hiring a data team
- You're NOT building a data warehouse
- You're NOT committing to a six-month implementation

---

## 4. DEMO (20 min)

_Follow the Demo Playbook structure. Pre-loaded workspaces, narrated scroll-through._

### Quick orientation (1 min)
Show the Dashbud home screen briefly. "Here's how it's organized: data sources, workspaces, conversations, dashboards."

### Demo 1: [Pick based on audience] (10 min)
Follow the arc:
1. **Connect** — "We connected to [data source]. Here's what Dashbud sees."
2. **Model** — "We taught Dashbud about this data. Notice the AI never saw the raw data — just field names."
3. **Explore** — Scroll through pre-built conversation. Simple question → chart → refinement → parametrization → table view.
4. **Save + Dashboard** — Show saved assets. Drop into a pre-built dashboard.
5. **Share** — "Your CEO sees this dashboard. Your ops lead sees a filtered version."

### Demo 2: Brief second example (5 min)
If time allows and audience is engaged, show a contrasting data source type (e.g., if Demo 1 was spreadsheet, show a database connection briefly).

### Live query (2-3 min)
"What do you want to know about this data? Give me a question."
Take one from the audience. Paste it. Let Dashbud answer.

### Privacy/security (weave in during demo)
- At the semantic model: "The AI never sees your data — just the field names."
- At the SQL tab (briefly): "This is a stable query. Same answer every time. Your audit trail."
- If healthcare/financial audience: "For direct database connections, your data never leaves your server."

---

## 5. USE CASES (5 min)

_Show 2-3 quick scenarios. These can be slides with screenshots or brief scroll-throughs of pre-built workspaces._

### Product-based business
"You sell products through wholesale and DTC. You want to see sales trends by channel, track inventory, understand which products are margin-positive, compare rep performance."
_(Forge & Frame / Primrose Home demo data)_

### Service-based business
"You run a professional services firm. You want to evaluate profitability by client, track utilization, measure marketing ROI, and produce monthly reports for your leadership team."

### Healthcare / regulated industry
"You have an EMR with years of patient visit data. You need operational reports without exposing sensitive data to AI platforms. Dashbud's schema-only approach means the AI never sees a patient record."

---

## 6. Q&A (10-15 min)

### Prepared for common questions:
- **"Why not just use Claude/ChatGPT?"** — "Claude can build you a report. Dashbud gives your whole team a reporting platform."
- **"How do I know the data is accurate?"** — SQL audit trail, common sense checks, same process as onboarding a human analyst.
- **"What about ERP/API integration?"** — Direct DB connections, file exports with auto-append, API connectors built on demand.
- **"What about data privacy/HIPAA?"** — AI only sees field names. Data stays in your database or in our managed infrastructure. Never shared with third parties or used for training.
- **"What happens if I cancel?"** — Export or delete. Your choice.
- **"Is this like Power BI / Tableau?"** — "Yes, but without the $10M budget and the six-month implementation."
- **"How much does it cost?"** — [Current pricing tiers — update before presentation]

---

## 7. CLOSE (2 min)

### Slide: Get started
- Free trial: getdashbud.com
- Book a demo: [Calendly link]
- Contact: [email]

### Closing line
"If you've got data and you're spending too much time wrangling it into answers — that's what we built Dashbud for. Try it, and let us know what you think."

---

## Prep Checklist
- [ ] Slides: problem, trade-offs, AI trap, positioning, Hormozi framework, anti-offer, use cases, close
- [ ] Pre-build 2-3 workspaces (spreadsheet, database, healthcare) with conversations and dashboards
- [ ] Test share dialog
- [ ] Copy-paste backup queries
- [ ] Agree on roles: who drives Demo 1 vs Demo 2
- [ ] Practice one-liners (15 seconds each)
- [ ] Check pricing page is current
- [ ] Have contact info ready for the organizer to distribute
