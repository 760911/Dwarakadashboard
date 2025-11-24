import 'package:dwarakadashboard/widgets/reminder_item.dart';
import 'package:dwarakadashboard/widgets/stat_card.dart';
import 'package:dwarakadashboard/widgets/ticket_card.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

       
            const Text(
              "Dwaraka Pride Management",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),

            
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 2.2,
              children: [
                StatCard(title: "Tickets Raised", value: "04", subtitle: "Active Tickets"),
                StatCard(title: "Conference Bookings", value: "01", subtitle: "Total Bookings"),
                StatCard(title: "Active Tenants", value: "12", subtitle: "Active Tenants"),
                StatCard(title: "Pending Payments", value: "03", subtitle: "Overdue Payments"),
              ],
            ),

            const SizedBox(height: 30),

         
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                
                Expanded(
                  flex: 2,
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 4,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),

                       
                      child: Image.asset(
                        'assets/images/Frame_250.png',
                        height: 250,    
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 20),

               
                Expanded(
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Reminders & Alerts",
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 15),

                          ReminderItem(
                            title: "Payment Reminder!",
                            desc: "Pending rent from 2 tenants",
                          ),
                          ReminderItem(
                            title: "Maintenance Alert",
                            desc: "AC servicing scheduled tomorrow",
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

          
            const Text(
              "Recent Tickets",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 3,
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              childAspectRatio: 2.2,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                TicketCard(code: "S09", title: "AC Not Working", status: "Active Ticket"),
                TicketCard(code: "S12", title: "Door Issue", status: "Pending Ticket"),
                TicketCard(code: "S15", title: "Light Flickering", status: "Resolved Ticket"),
              ],
            ),

            const SizedBox(height: 30),

       
            Row(
              children: [
                Expanded(
                    child: Card(
                  child: SizedBox(
                    height: 320,
                    child: const Center(child: Text("Calendar Placeholder")),
                  ),
                )),
                const SizedBox(width: 20),
                Expanded(
                    child: Card(
                  child: SizedBox(
                    height: 320,
                    child: const Center(child: Text("Upcoming Events Placeholder")),
                  ),
                )),
              ],
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
