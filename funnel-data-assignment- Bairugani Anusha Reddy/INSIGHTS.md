# KEY INSIGHTS

### **Funnel Conversion**

The funnel **Loaded → Interact → Clicks → Purchase** is split by device (desktop & mobile), showing users, conversion percentages from previous step, and conversion from start.

**Desktop**:

Loaded → Interact: 49 → 33 users (32.65% drop)

Interact → Clicks: 33 → 17 users (48.48% drop)

Clicks → Purchase: 17 → 6 users (64.71% drop)

**Mobile**:

Loaded → Interact: 53 → 42 users (20.75% drop)

Interact → Clicks: 42 → 24 users (42.86% drop)

Clicks → Purchase: 24 → 9 users (62.5% drop)

### **Observations**

**Main Drop-offs**

Desktop: Largest drop occurs at **Clicks → Purchase** (64.71%).

Mobile: Largest drop also occurs at **Clicks → Purchase** (62.5%).

**Overall Conversion**

Desktop: Only 12.24% of loaded users complete purchase.

Mobile: 16.98% of loaded users complete purchase.

**Plausible Drop-off Reasons**

Users may abandon due to confusing page layout or difficult-to-use buttons.

Slow loading times or technical issues might cause user frustration.

Uncertainty about the product or payment process could lead to purchase hesitation.

### Intent Distribution

| Intent | Count in Purchase Sessions |
| --- | --- |
| product_search | 14 |
| product_comparison | 8 |

Interpretation:

- **product_search** appears in 14 sessions with Purchase → strongest correlation.
- **product_comparison** appears in 8 sessions → second strongest.

Cancellation policy check (SLA)

| total_orders | canceled | violations | violation_rate_pct |
| --- | --- | --- | --- |
| 15 | 2 | 1 | 50.00 |
- Out of **15 total orders**, only **2 were canceled** → low cancellation rate (**13.3%** of total).
- But out of those 2 cancellations, **1 broke the SLA rule** (canceled after 60 minutes).
- This gives a **50% violation rate among canceled orders**, which is quite high.
- However, if we look at violations compared to all orders, it’s only **6.7%** of total orders — so the overall business impact is small.

 **Cancellations are rare, but when they happen, half are breaking the SLA.**

Key Insights for Merchant Action

- Focus on improving **Clicks → Purchase** stage on both desktop and mobile
- Simplify mobile and desktop UI and ensure buttons are clear and accessible
- Reduce page load times to prevent user frustration
- Provide more information upfront (e.g., product details, payment process, stock availability)
- Monitor top intents (**product_search**, **product_comparison**) to guide personalized support or recommendations