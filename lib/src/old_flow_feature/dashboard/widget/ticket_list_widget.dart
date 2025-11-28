import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/ticket_tile.dart';
import 'package:flutter/material.dart';

class TicketListWidget extends StatelessWidget {
  TicketListWidget({super.key});

  final List<TicketType> ticketTypes = [
    TicketType(color: Colors.red, title: 'Super Early: 2 for 1', sales: 'up'),
    TicketType(color: Colors.blue, title: 'Super Early pass', sales: 'up'),
    TicketType(color: Colors.yellow, title: 'Early bird pass', sales: 'down'),
    TicketType(color: Colors.redAccent, title: 'Regular pass', sales: 'up'),
    TicketType(
        color: Colors.lightBlue, title: 'Grand conference pass', sales: 'up'),
    TicketType(color: Colors.lightGreen, title: 'Two day pass', sales: 'down'),
    TicketType(color: Colors.green, title: 'Regular walk-in', sales: 'up'),
    TicketType(
        color: Colors.deepPurple,
        title: 'Grand conference walk-in',
        sales: 'up'),
    TicketType(color: Colors.orange, title: 'DXS Student Pass', sales: 'up'),
    TicketType(color: Colors.green, title: 'Student Pass', sales: 'up'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Sizes.p16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Ticket Types',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  'Sales',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          ...ticketTypes.map((ticket) => TicketTile(ticket: ticket)).toList(),
        ],
      ),
    );
  }
}
