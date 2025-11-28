import 'package:flutter/material.dart';

class TicketTile extends StatelessWidget {
  final TicketType ticket;

  TicketTile({required this.ticket});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: ticket.color,
        radius: 10,
      ),
      title: Text(ticket.title, style: TextStyle(fontSize: 16)),
      trailing: Icon(
        ticket.sales == 'up' ? Icons.trending_up : Icons.trending_down,
        color: ticket.sales == 'up' ? Colors.green : Colors.red,
      ),
      contentPadding: EdgeInsets.symmetric(vertical: 8.0),
    );
  }
}


class TicketType {
  final Color color;
  final String title;
  final String sales;

  TicketType({
    required this.color,
    required this.title,
    required this.sales,
  });
}