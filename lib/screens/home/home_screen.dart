import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16.0, right: 16.0, left: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. TODAY'S TASKS Section
            Padding(
              padding: const EdgeInsets.only(bottom: 30.0),
              child: _buildTasksCard(),
            ),

            // 2. CURRENT CHALLENGES Section
            Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: _buildSectionHeader(
                "CURRENT CHALLENGES",
                buttonText: "View Challenges",
                showArrow: true,
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 30.0),
              child: SizedBox(
                height: 120, // enough height for the card
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3, // simulate 3 challenge cards
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    return SizedBox(
                      width:
                          MediaQuery.of(context).size.width *
                          0.70, // nice card width
                      child: _buildChallengeCard(),
                    );
                  },
                ),
              ),
            ),

            // 3. XP PROGRESS Section
            Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: _buildSectionHeader(
                "XP PROGRESS",
                buttonText: "View Leaderboards",
                showArrow: true,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 30.0),
              child: Row(
                children: [
                  Expanded(child: _buildStatCard("+3460 XP", "This Month")),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard("#24", "Position In Bronze Tier"),
                  ),
                ],
              ),
            ),

            // 4. CONTINUE WATCHING Section
            _buildSectionHeader(
              "CONTINUE WATCHING",
              buttonText: "View All Episodes",
              showArrow: true,
            ),
            // ... Video widget would go here
          ],
        ),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildSectionHeader(
    String title, {
    String? buttonText,
    bool showArrow = false,
    String? subtitle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                fontFamily: 'Roboto', // Default condensed font works well here
                letterSpacing: 0.5,
              ),
            ),
            if (buttonText != null)
              InkWell(
                onTap: () {},
                child: Row(
                  children: [
                    if (title == "TODAY'S TASKS") ...[
                      // The "View Task List" button style from screenshot
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade700),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          buttonText,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ] else ...[
                      // The simple text link style
                      Text(
                        buttonText,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                      ),
                      if (showArrow)
                        const Icon(
                          Icons.arrow_forward,
                          size: 14,
                          color: Colors.white70,
                        ),
                    ],
                  ],
                ),
              ),
          ],
        ),
        if (subtitle != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                subtitle,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildTasksCard() {
    return SizedBox(
      width: double.infinity,
      height: 180,
      child: Card(
        elevation: 0,
        // The screenshot has a slight gradient or plain dark fill
        color: const Color(0xFF161616),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: _buildSectionHeader(
                    "TODAY'S TASKS",
                    buttonText: "View Task List",
                    subtitle: "No tasks yet",
                  ),
                ),
              ],
            ),
            Column(
              children: [
                const Text(
                  "NO TASKS CREATED FOR TODAY.",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  "Go to the Task List and add some!",
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChallengeCard() {
    return Container(
      width: double
          .infinity, // Full width for now, or use ListView for horizontal scroll
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, // White card as seen in screenshot
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  "Incorporate Intentional Mo...",
                  style: TextStyle(
                    color: Colors.black, // Black text on white card
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "12/14 days completed",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: 12 / 14,
                      backgroundColor: Colors.grey.shade300,
                      color: const Color(0xFFD32F2F), // Red progress bar
                      minHeight: 6,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              // The Checkbox box
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.transparent,
                ), // Empty for now
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF161616),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF333333)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}
