
# 📊 Developer's Guide: Monitoring & Scaling AI

Since Critics Math is now a free app using the Gemini Free Tier, here is how you can manage your "Speed Limit" as your user base grows.

### 1. How to Monitor your Usage
You don't have to guess how many people are using your app. Google provides a dashboard:
1.  Go to [Google AI Studio](https://aistudio.google.com/).
2.  Click on the **Settings** (Gear icon) or look for **"Plan & Billing"**.
3.  You will see a graph showing exactly how many "Requests" your API key has handled today.
    *   *Green Graph*: You are safe.
    *   *Red Spikes*: Users are hitting the "Ceiling" and seeing the "Wait 60s" message.

### 2. Understanding the "Shared" Limit
*   **Crucial Concept**: The 15 requests/minute limit is **SHARED** across all users.
*   **Scenario A (2 Users)**: Each user can solve 7 problems per minute. (No problem).
*   **Scenario B (100 Users)**: If they all click "Solve" at the exact same second, 85 of them will see the "Wait 60s" message.

### 3. When is it time to Upgrade?
Don't upgrade just because you have 100 users. Upgrade only if:
1.  **Consistent Complaints**: Your "Support" inbox has multiple messages saying "The app is always busy."
2.  **Daily Cap**: You consistently hit the **1,500 daily requests** limit before the day is over.
3.  **Revenue Potential**: If you decide to add the "Go Premium" feature back later, you should definitely upgrade to the Paid Tier to ensure your paying customers never wait.

### 4. How to scale to the "Paid Tier"
If you decide to upgrade:
1.  In Google AI Studio, switch your project to **"Pay-as-you-go"**.
2.  **Cost**: It is surprisingly cheap. For $1.00, you can solve roughly **10,000 math problems**. 
3.  **Benefit**: The request limit jumps from 15 per minute to **2,000 per minute** (virtually unlimited for a small app).

### 5. Keeping it Free Forever
If you want to keep it 100% free but have too many users, you can:
*   Encourage users to star their favorite solutions (History) so they don't have to re-solve the same problem twice.
*   The **History** feature in your app already saves API requests because it loads from local memory, not the AI!

**Your app is currently optimized for a smooth "Free" launch. Good luck! 🚀**
