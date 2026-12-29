---
name: mkt-plan-sending-setup
description: "When the user wants cold email to reach the inbox: 'set up domains for cold email', 'why are my emails going to spam', 'SPF DKIM DMARC', 'how many emails can I send a day', 'warm up my inbox'. Plans domains, authentication, warmup, volume caps, list checks, opt-out and legal checks. Not for writing emails (see mkt-write-cold-email)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (optional)"
  outputs: "sending-setup"
---

# Plan sending setup

**Job:** Plan the sending setup that keeps cold email out of spam and protects the main domain.

## Inputs

- **Current setup:** from the user: main domain, email provider, sending tool, planned daily volume,
  where recipients are (countries). Ask once for what's missing; plan with placeholders for the rest.
- `product` (optional): `.atomic/context/product.md`, for the company name and domain.

## Procedure

1. **Protect the main domain.** Send cold email from one or more secondary domains that look like the
   brand (e.g. `getbrand.com`), redirecting to the main site. Never cold email from the main domain.
2. **Mailboxes:** a few real-named mailboxes per secondary domain, each with a photo and signature.
3. **Authentication** per domain: SPF, DKIM and DMARC (start at `p=none` with reporting, tighten later),
   plus a custom tracking domain if the tool tracks clicks. Give the record types to add; say to copy the
   exact values from the email provider.
4. **Warm up** new mailboxes for two to four weeks before cold sending, starting low and rising slowly.
5. **Volume caps:** a conservative rule of thumb is 30-50 cold emails per mailbox per day. Scale by adding
   mailboxes, not by raising the cap. Spread sends through the working day.
6. **List hygiene:** verify every address before sending; remove role addresses (info@, sales@) and
   catch-alls you can't verify. Pause a campaign if bounces pass about 3%.
7. **Tracking:** turn off open tracking (it hurts deliverability and opens are unreliable); keep reply
   tracking. Plain text, few or no links.
8. **Opt-out and law:** every email offers an easy opt-out and includes the sender's name and postal
   address. Rules differ by country (for example, some EU countries require prior consent for cold
   email). Flag the recipient countries for the user to check; this is not legal advice.
9. **Monitoring:** watch bounce rate, spam complaints (keep well under 0.3%, Gmail's limit), and replies;
   check domain reputation tools the provider offers.

## Output

`.atomic/artifacts/sending-setup.md`

```markdown
# Sending setup: <company>
- **Main domain:** <domain> (never cold email from it) · **Planned volume:** <per day or [NEEDS]>

## Domains and mailboxes
| Secondary domain | Mailboxes | Redirects to |
|------------------|-----------|--------------|

## Authentication checklist
- [ ] SPF · [ ] DKIM · [ ] DMARC (p=none → quarantine) · [ ] tracking domain

## Warmup and volume
- Warmup: <weeks> · Cap: <N> per mailbox per day · Mailboxes needed: <volume ÷ cap>

## List hygiene
- …
## Tracking
- Open tracking: off · Click tracking: <off or custom domain>

## Opt-out and legal
- … · Recipient countries to check: <list or [NEEDS]>

## Pause rules
- Bounces > ~3% · Spam complaints approaching 0.3% · …
```

## Done when

- [ ] Main domain is excluded from cold sending
- [ ] SPF, DKIM and DMARC are listed for every sending domain
- [ ] A per-mailbox daily cap and the mailboxes needed for the planned volume are given
- [ ] Open tracking is off; opt-out, postal address and a country check are included
