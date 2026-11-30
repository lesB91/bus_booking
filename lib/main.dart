import 'package:flutter/material.dart';

const _ink = Color(0xFF172033);
const _teal = Color(0xFF00515B);
const _blue = Color(0xFF405CC4);
const _page = Color(0xFFF8F8FE);
const _tint = Color(0xFFF0F2FF);
const _sky = Color(0xFFB4EAF6);
const _amber = Color(0xFFFFE0C5);

void main() => runApp(const TransitGoApp());

class TransitGoApp extends StatelessWidget {
  const TransitGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TransitGo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _page,
        colorScheme: ColorScheme.fromSeed(seedColor: _teal),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: _page,
          foregroundColor: _ink,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class Trip {
  const Trip({required this.from, required this.to, required this.isKenya});

  final String from;
  final String to;
  final bool isKenya;

  String get currency => isKenya ? 'KSh' : '\$';
  int get seatPrice => isKenya ? 1500 : 28;
  int get serviceFee => isKenya ? 150 : 3;
  int get discount => isKenya ? 300 : 6;
  int get total => seatPrice * 2 + serviceFee - discount;
  String get date => 'Thu, Oct 24';
  String get departure => '07:00 AM';
  String get seats => '4A, 4B';
  String get amount =>
      isKenya ? 'KSh ${_comma(total)}' : '\$${total.toStringAsFixed(2)}';

  static String _comma(int value) {
    final digits = value.toString();
    return digits.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _from = TextEditingController(text: 'Nairobi');
  final _to = TextEditingController(text: 'Kisumu');
  bool _coach = true;

  @override
  void dispose() {
    _from.dispose();
    _to.dispose();
    super.dispose();
  }

  Trip _trip({bool? kenya}) {
    final isKenya = kenya ?? !(_from.text.toLowerCase().contains('new york'));
    return Trip(
      from: _from.text.trim().isEmpty ? 'Nairobi' : _from.text.trim(),
      to: _to.text.trim().isEmpty ? 'Kisumu' : _to.text.trim(),
      isKenya: isKenya,
    );
  }

  void _openResults({bool? kenya}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BusResultsScreen(trip: _trip(kenya: kenya)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _brandBar(
        'Search',
        onAccount: () => _message(context, 'Your profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 22),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Good morning, Alex 👋',
                  style: Theme.of(context).textTheme.headlineSmall
                      ?.copyWith(color: _ink, fontWeight: FontWeight.w800),
                ),
              ),
              const _Pill(
                label: '● Live On-time',
                color: _amber,
                textColor: _ink,
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Where are you heading today?',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 22),
          _CoachToggle(
            coach: _coach,
            onChanged: (value) => setState(() => _coach = value),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Text(
                'FAST RE-BOOK',
                style: TextStyle(
                  color: _ink.withValues(alpha: .75),
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                ),
              ),
              const Spacer(),
              const Text(
                '2 saved',
                style: TextStyle(color: _blue, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _Card(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                _RouteField(
                  controller: _from,
                  label: 'FROM',
                  icon: Icons.radio_button_checked,
                  color: _teal,
                ),
                const SizedBox(height: 8),
                _RouteField(
                  controller: _to,
                  label: 'TO',
                  icon: Icons.location_on_outlined,
                  color: _blue,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _InputTile(
                        icon: Icons.calendar_month_outlined,
                        title: 'DATE',
                        subtitle: 'Thu, Oct 24',
                        onTap: () =>
                            _message(context, 'Travel date: Thu, Oct 24'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: _InputTile(
                        icon: Icons.people_outline,
                        title: 'PASSENGERS',
                        subtitle: '1 Adult',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: const [
                    Icon(
                      Icons.verified_outlined,
                      color: Color(0xFF9B6B25),
                      size: 19,
                    ),
                    SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        'Guaranteed seat assignment',
                        style: TextStyle(color: Colors.black54),
                      ),
                    ),
                    _Pill(label: 'Free Wi-Fi', color: _tint, textColor: _blue),
                  ],
                ),
                const SizedBox(height: 14),
                _PrimaryButton(
                  label: 'Search Buses',
                  icon: Icons.arrow_forward,
                  onPressed: _openResults,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            height: 118,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [_teal, Color(0xFF168192), Color(0xFFB8DCE2)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            child: const Text(
              'YOUR NEXT JOURNEY\nSTARTS HERE',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                height: 1.35,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Icon(Icons.trending_up, color: _blue),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Popular Intercity Routes',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              TextButton(
                onPressed: () => _openResults(kenya: true),
                child: const Text('View all'),
              ),
            ],
          ),
          const SizedBox(height: 4),
          _PopularRouteCard(
            from: 'Nairobi',
            to: 'Kisumu',
            info: 'Direct  ·  6h 45m  ·  18 departures',
            price: 'KSh 1,500',
            onTap: () => _openResults(kenya: true),
          ),
          const SizedBox(height: 10),
          _PopularRouteCard(
            from: 'Nairobi',
            to: 'Nakuru',
            info: 'Frequent local  ·  2h 30m',
            price: 'KSh 600',
            onTap: () {
              _from.text = 'Nairobi';
              _to.text = 'Nakuru';
              _openResults(kenya: true);
            },
          ),
          const SizedBox(height: 10),
          _PopularRouteCard(
            from: 'New York',
            to: 'Boston',
            info: 'Direct  ·  4h 10m  ·  12 departures',
            price: '\$28',
            onTap: () {
              _from.text = 'New York';
              _to.text = 'Boston';
              _openResults(kenya: false);
            },
          ),
          const SizedBox(height: 16),
          const _Pill(
            label: '⬡  Safe Travel Guarantee    •    Instant M-Pesa Refunds',
            color: _tint,
            textColor: _blue,
          ),
        ],
      ),
      bottomNavigationBar: _BottomNav(selected: 0, onSelect: _selectTab),
    );
  }

  void _selectTab(int index) {
    if (index == 1) {
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => const TicketsScreen()));
    } else if (index == 2) {
      _openResults();
    } else if (index == 3) {
      _message(context, 'Your profile');
    }
  }
}

class BusResultsScreen extends StatelessWidget {
  const BusResultsScreen({super.key, required this.trip});

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final fare = trip.isKenya ? 'KSh 1,500' : '\$28.00';
    return Scaffold(
      appBar: _pageBar(context, 'Trip Results'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 22),
        children: [
          _Card(
            child: Row(
              children: [
                const _IconBubble(icon: Icons.directions_bus, color: _sky),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '${trip.date} • 1 Passenger • ${trip.from} to ${trip.to}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.tune, size: 18),
                  label: const Text('Modify'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _FilterChip(label: 'All buses', selected: true, onTap: () {}),
                _FilterChip(label: 'Earliest (07:00 AM)', onTap: () {}),
                _FilterChip(label: 'Lowest price', onTap: () {}),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _BusCard(
            company: trip.isKenya
                ? 'Easy Coach Scania High-Deck'
                : 'TransitGo Cruiser AC',
            departure: trip.departure,
            arrival: trip.isKenya ? '01:45 PM' : '11:10 AM',
            price: fare,
            seatsLeft: 8,
            badge: 'FASTEST',
            onSelect: () => _openSeats(context, trip),
          ),
          const SizedBox(height: 14),
          _BusCard(
            company: trip.isKenya
                ? 'Modern Coast Express'
                : 'NorthStar Express',
            departure: '08:30 AM',
            arrival: trip.isKenya ? '03:15 PM' : '12:40 PM',
            price: trip.isKenya ? 'KSh 1,800' : '\$32.00',
            seatsLeft: 15,
            onSelect: () => _openSeats(context, trip),
          ),
          const SizedBox(height: 14),
          _BusCard(
            company: trip.isKenya ? 'Guardian Angel Coach' : 'CityLink Premium',
            departure: '05:30 PM',
            arrival: trip.isKenya ? '12:15 AM' : '09:40 PM',
            price: trip.isKenya ? 'KSh 1,200' : '\$24.00',
            seatsLeft: 4,
            badge: 'POPULAR',
            onSelect: () => _openSeats(context, trip),
          ),
          const SizedBox(height: 18),
          _Card(
            color: _tint,
            child: const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: _IconBubble(icon: Icons.confirmation_number_outlined),
              title: Text(
                'Guaranteed Departures',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: Text(
                'Live tracking and mobile boarding passes on your phone.',
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openSeats(BuildContext context, Trip trip) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => SeatSelectionScreen(trip: trip)),
    );
  }
}

class SeatSelectionScreen extends StatefulWidget {
  const SeatSelectionScreen({super.key, required this.trip});

  final Trip trip;

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  final Set<String> _selected = {'4A', '4B'};
  final Set<String> _booked = {'2A', '3D', '5B'};
  bool _upperDeck = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _pageBar(context, 'Seat Selection'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
        children: [
          _Card(
            child: Column(
              children: [
                const Row(
                  children: [
                    Icon(Icons.directions_bus, color: _teal),
                    SizedBox(width: 12),
                    Text(
                      'Choose your seats',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('Lower Deck')),
                    ButtonSegment(value: true, label: Text('Upper Deck')),
                  ],
                  selected: {_upperDeck},
                  onSelectionChanged: (selection) =>
                      setState(() => _upperDeck = selection.first),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            color: _amber,
            child: const Row(
              children: [
                Icon(Icons.timer_outlined, color: Color(0xFF814400)),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'SEAT HOLD TIMER\n08:38',
                    style: TextStyle(
                      color: Color(0xFF673900),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                _Pill(
                  label: '2 locked',
                  color: Colors.white70,
                  textColor: _ink,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            child: Wrap(
              alignment: WrapAlignment.spaceAround,
              spacing: 18,
              runSpacing: 10,
              children: const [
                _SeatLegend(color: Colors.white, label: 'Available'),
                _SeatLegend(color: _teal, label: 'Selected'),
                _SeatLegend(color: Color(0xFFDCE1F7), label: 'Booked'),
                _SeatLegend(color: _amber, label: 'Women'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _tint,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.airline_seat_recline_extra, color: _blue),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'FRONT CABIN\nDriver Bay',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      Icon(Icons.sensors, color: _teal),
                      SizedBox(width: 4),
                      Text(
                        'Front Entry',
                        style: TextStyle(
                          color: _teal,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      'WIN A',
                      style: TextStyle(
                        color: Colors.black54,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'AIS B',
                      style: TextStyle(
                        color: Colors.black54,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text('AISLE', style: TextStyle(color: Colors.black38)),
                    Text(
                      'AIS C',
                      style: TextStyle(
                        color: Colors.black54,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'WIN D',
                      style: TextStyle(
                        color: Colors.black54,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                for (var row = 1; row <= 6; row++) ...[
                  Row(
                    children: [
                      _SeatButton(
                        seat:
                            '$row'
                            'A',
                        selected: _selected.contains('${row}A'),
                        booked: _booked.contains('${row}A'),
                        onTap: () => _toggle('${row}A'),
                      ),
                      const SizedBox(width: 7),
                      _SeatButton(
                        seat:
                            '$row'
                            'B',
                        selected: _selected.contains('${row}B'),
                        booked: _booked.contains('${row}B'),
                        onTap: () => _toggle('${row}B'),
                      ),
                      const Spacer(),
                      _SeatButton(
                        seat:
                            '$row'
                            'C',
                        selected: _selected.contains('${row}C'),
                        booked: _booked.contains('${row}C'),
                        onTap: () => _toggle('${row}C'),
                      ),
                      const SizedBox(width: 7),
                      _SeatButton(
                        seat:
                            '$row'
                            'D',
                        selected: _selected.contains('${row}D'),
                        booked: _booked.contains('${row}D'),
                        onTap: () => _toggle('${row}D'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _tint,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'EMERGENCY EXIT                         Keep Clear',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _blue,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const _Pill(
                  label: 'REAR OF BUS',
                  color: _tint,
                  textColor: Colors.black54,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: _AmenityTile(
                  icon: Icons.wifi,
                  title: 'Free 5G',
                  subtitle: 'Onboard',
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _AmenityTile(
                  icon: Icons.power,
                  title: 'Power AC',
                  subtitle: 'All Seats',
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _AmenityTile(
                  icon: Icons.luggage_outlined,
                  title: '20kg Luggage',
                  subtitle: 'Included',
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${_selected.length} seats  ·  ${widget.trip.currency} ${widget.trip.seatPrice * _selected.length}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              _PrimaryButton(
                label: 'Continue to Details',
                icon: Icons.arrow_forward,
                onPressed: _selected.isEmpty
                    ? null
                    : () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => CheckoutScreen(
                            trip: widget.trip,
                            seats: _selected.toList()..sort(),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _toggle(String seat) {
    if (_booked.contains(seat)) return;
    setState(() {
      if (_selected.contains(seat)) {
        _selected.remove(seat);
      } else {
        _selected.add(seat);
      }
    });
  }
}

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key, required this.trip, required this.seats});

  final Trip trip;
  final List<String> seats;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _age = TextEditingController(text: '29');
  int _gender = 0;
  int _payment = 0;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _age.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    final currency = trip.currency;
    final base = trip.seatPrice * widget.seats.length;
    final total = base + trip.serviceFee - trip.discount;
    final amount = trip.isKenya
        ? '$currency ${_formatNumber(total)}'
        : '$currency${total.toStringAsFixed(2)}';
    final places = trip.isKenya
        ? ('Nairobi Railways Terminus', 'Kisumu Mega City / Bus Park')
        : ('Port Authority Bus Terminal', 'South Station Bus Terminal');

    return Scaffold(
      appBar: _pageBar(context, 'Checkout'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
        children: [
          _Card(
            color: _teal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${trip.from} → ${trip.to}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${trip.date}  •  ${trip.departure}  •  Seats ${widget.seats.join(', ')}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            color: _amber,
            child: const Row(
              children: [
                Icon(Icons.lock_clock_outlined, color: Color(0xFF814400)),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Seats reserved for you',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                _Pill(
                  label: '08:38',
                  color: Color(0xFF9B5100),
                  textColor: Colors.white,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: Color(0xFFE0E5FF),
                      child: Text('1', style: TextStyle(color: _ink)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Passenger 1 (Primary Contact)',
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _FormField(
                  label: 'Full Name (as per Govt. ID)',
                  controller: _name,
                  hint: trip.isKenya ? 'Brian Omondi' : 'Alex Morgan',
                  icon: Icons.badge_outlined,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    SizedBox(
                      width: 88,
                      child: _FormField(
                        label: 'Age',
                        controller: _age,
                        hint: '29',
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Gender',
                            style: TextStyle(color: Colors.black54),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 4,
                            children: List.generate(3, (index) {
                              final labels = ['Male', 'Female', 'Other'];
                              return ChoiceChip(
                                label: Text(labels[index]),
                                selected: _gender == index,
                                onSelected: (_) =>
                                    setState(() => _gender = index),
                                selectedColor: _teal,
                                labelStyle: TextStyle(
                                  color: _gender == index ? Colors.white : _ink,
                                  fontWeight: FontWeight.w600,
                                ),
                                showCheckmark: false,
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _FormField(
                  label: 'Mobile Number',
                  controller: _phone,
                  hint: trip.isKenya ? '+254 712 345 678' : '+1 (555) 234-8901',
                  icon: Icons.phone_iphone,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 12),
                _FormField(
                  label: 'Email Address',
                  controller: _email,
                  hint: trip.isKenya
                      ? 'brian.omondi@gmail.com'
                      : 'alex.morgan@email.com',
                  icon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 18),
                _StopTile(
                  title: 'BOARDING POINT (SELECTED)',
                  place: places.$1,
                  note: 'Report by 06:30 AM  (Departs 07:00 AM)',
                  icon: Icons.radio_button_checked,
                ),
                const SizedBox(height: 8),
                _StopTile(
                  title: 'DROPPING POINT',
                  place: places.$2,
                  note: 'Estimated arrival 01:45 PM',
                  icon: Icons.location_on_outlined,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            child: const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: _IconBubble(icon: Icons.directions_bus, color: _sky),
              title: Text(
                'TransitGo Cruiser AC',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: Text('Free Wi-Fi • Power Outlets • Reclining Seats'),
              trailing: Icon(Icons.verified, color: _teal),
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Fare Breakdown',
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    _Pill(
                      label: '${widget.seats.length} Passengers',
                      color: _sky,
                      textColor: _teal,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _FareRow(
                  label: 'Base Fare (${widget.seats.length} seats)',
                  value: '$currency ${_formatNumber(base)}',
                ),
                _FareRow(
                  label: trip.isKenya
                      ? 'Service & County Transit Levy'
                      : 'Service & Transit Tax',
                  value: '$currency ${_formatNumber(trip.serviceFee)}',
                ),
                _FareRow(
                  label: 'Promo: ${trip.isKenya ? 'KARIBU10' : 'TRANSIT10'}',
                  value: '-$currency ${_formatNumber(trip.discount)}',
                  color: _teal,
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE1E7FF),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'TOTAL PAYABLE AMOUNT\nInclusive of local surcharges',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Text(
                        amount,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Payment Method',
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    const Icon(Icons.lock_outline, size: 17),
                    const SizedBox(width: 4),
                    const Text(
                      '256-bit Encrypted',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ..._paymentOptions(trip).asMap().entries.map(
                  (entry) => _PaymentTile(
                    title: entry.value.$1,
                    subtitle: entry.value.$2,
                    icon: entry.value.$3,
                    selected: _payment == entry.key,
                    onTap: () => setState(() => _payment = entry.key),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
          color: Colors.white,
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total', style: TextStyle(color: Colors.black54)),
                  Text(
                    amount,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _PrimaryButton(
                  label: 'Confirm & Pay $amount',
                  icon: Icons.lock_outline,
                  onPressed: () {
                    if (_name.text.trim().isEmpty ||
                        _phone.text.trim().isEmpty ||
                        _email.text.trim().isEmpty) {
                      _message(
                        context,
                        'Enter your name, mobile number, and email to continue.',
                      );
                      return;
                    }
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute<void>(
                        builder: (_) => TicketsScreen(
                          trip: trip,
                          passengerName: _name.text.trim(),
                          seats: widget.seats,
                          amount: amount,
                        ),
                      ),
                      (route) => route.isFirst,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<(String, String, IconData)> _paymentOptions(Trip trip) {
    if (trip.isKenya) {
      return [
        (
          'M-Pesa / Safaricom (Express STK Push)',
          'Instant mobile money prompt on your phone',
          Icons.phone_android,
        ),
        (
          'Airtel Money Kenya',
          'Fast mobile wallet checkout',
          Icons.account_balance_wallet_outlined,
        ),
        (
          'Credit / Debit Card (Visa / Mastercard)',
          'Card ending in •••• 4289',
          Icons.credit_card,
        ),
      ];
    }
    return [
      (
        'Google Pay / Mobile Wallet',
        'Fast 1-tap checkout',
        Icons.account_balance_wallet_outlined,
      ),
      ('Credit / Debit Card', 'Visa ending in •••• 4289', Icons.credit_card),
      (
        'Instant Bank Transfer / ACH',
        'Direct checking authorization',
        Icons.account_balance,
      ),
    ];
  }
}

class TicketsScreen extends StatefulWidget {
  const TicketsScreen({
    super.key,
    this.trip,
    this.passengerName = 'Brian Omondi',
    this.seats = const ['4A', '4B'],
    this.amount = 'KSh 2,850',
  });

  final Trip? trip;
  final String passengerName;
  final List<String> seats;
  final String amount;

  @override
  State<TicketsScreen> createState() => _TicketsScreenState();
}

class _TicketsScreenState extends State<TicketsScreen> {
  bool _upcoming = true;

  @override
  Widget build(BuildContext context) {
    final trip =
        widget.trip ?? const Trip(from: 'Nairobi', to: 'Kisumu', isKenya: true);
    return Scaffold(
      appBar: _brandBar(
        'My Trips',
        onAccount: () => _message(context, 'Your profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        children: [
          _CoachToggle(
            coach: _upcoming,
            firstLabel: 'Upcoming (1)',
            secondLabel: 'Past Trips (4)',
            onChanged: (value) => setState(() => _upcoming = value),
          ),
          const SizedBox(height: 16),
          if (_upcoming)
            _TicketPass(
              trip: trip,
              passenger: widget.passengerName,
              seats: widget.seats,
              amount: widget.amount,
            )
          else
            _Card(
              child: ListTile(
                leading: const _IconBubble(icon: Icons.check_circle_outline),
                title: const Text(
                  'Nairobi → Mombasa',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                subtitle: const Text('Sep 12, 2024 • Completed • Modern Coast'),
                trailing: TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => BusResultsScreen(trip: trip),
                    ),
                  ),
                  child: const Text('Rebook'),
                ),
              ),
            ),
          const SizedBox(height: 14),
          _Card(
            color: _tint,
            child: const Row(
              children: [
                _IconBubble(icon: Icons.luggage_outlined),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Included Baggage',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      SizedBox(height: 4),
                      Text('2 stowed bags (50lbs) + 1 carry-on'),
                    ],
                  ),
                ),
                Icon(Icons.wifi, color: _teal),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Recent History',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              TextButton(
                onPressed: () => setState(() => _upcoming = false),
                child: const Text('View All (4)'),
              ),
            ],
          ),
          _Card(
            child: ListTile(
              leading: const _IconBubble(icon: Icons.check_circle_outline),
              title: const Text(
                'Nairobi → Mombasa',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: const Text('Sep 12, 2024 • Completed • Modern Coast'),
              trailing: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => BusResultsScreen(trip: trip),
                  ),
                ),
                child: const Text('Rebook'),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BottomNav(
        selected: 1,
        onSelect: (index) {
          if (index == 0) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
              (route) => false,
            );
          } else if (index == 2) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => BusResultsScreen(trip: trip),
              ),
            );
          } else if (index == 3) {
            _message(context, 'Your profile');
          }
        },
      ),
    );
  }
}

class _TicketPass extends StatelessWidget {
  const _TicketPass({
    required this.trip,
    required this.passenger,
    required this.seats,
    required this.amount,
  });

  final Trip trip;
  final String passenger;
  final List<String> seats;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return _Card(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          Row(
            children: [
              const _IconBubble(icon: Icons.directions_bus, color: _sky),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '${trip.from} → ${trip.to}',
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const _Pill(label: '● CONFIRMED', color: _tint, textColor: _teal),
            ],
          ),
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '${trip.date}  •  ${trip.departure}  •  ${seats.join(', ')}',
              style: const TextStyle(color: Colors.black54),
            ),
          ),
          const Divider(height: 28, thickness: 1),
          Row(
            children: [
              const Icon(Icons.person_outline, color: _blue),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  passenger,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              Text(amount, style: const TextStyle(fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _tint,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                _PseudoQr(),
                const SizedBox(height: 12),
                const Text(
                  'Scan at bus entrance or gate reader',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const Text(
                  'High screen brightness recommended',
                  style: TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () =>
                      _message(context, 'Your ticket is ready to download.'),
                  icon: const Icon(Icons.download_outlined),
                  label: const Text('Download PDF'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _message(
                    context,
                    'Your ticket details are ready to share by SMS.',
                  ),
                  icon: const Icon(Icons.sms_outlined),
                  label: const Text('M-Pesa SMS Ticket'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PseudoQr extends StatelessWidget {
  _PseudoQr();

  final List<int> _pattern = List<int>.generate(100, (index) {
    final row = index ~/ 10;
    final col = index % 10;
    final finder =
        (row < 3 && col < 3) || (row < 3 && col > 6) || (row > 6 && col < 3);
    if (finder) {
      final localRow = row < 3 ? row : row - 7;
      final localCol = col < 3 ? col : col - 7;
      return localRow == 0 || localRow == 2 || localCol == 0 || localCol == 2
          ? 1
          : 0;
    }
    return ((row * 7 + col * 3 + row * col) % 5 == 0 || (row + col) % 7 == 0)
        ? 1
        : 0;
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 182,
      height: 182,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _pattern.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 10,
          crossAxisSpacing: 2,
          mainAxisSpacing: 2,
        ),
        itemBuilder: (_, index) => DecoratedBox(
          decoration: BoxDecoration(
            color: _pattern[index] == 1 ? _ink : Colors.white,
            borderRadius: BorderRadius.circular(1),
          ),
        ),
      ),
    );
  }
}

class _BusCard extends StatelessWidget {
  const _BusCard({
    required this.company,
    required this.departure,
    required this.arrival,
    required this.price,
    required this.seatsLeft,
    required this.onSelect,
    this.badge,
  });

  final String company;
  final String departure;
  final String arrival;
  final String price;
  final int seatsLeft;
  final VoidCallback onSelect;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return _Card(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _IconBubble(icon: Icons.directions_bus, color: _tint),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  company,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              if (badge != null)
                _Pill(
                  label: badge!,
                  color: badge == 'POPULAR' ? _amber : _tint,
                  textColor: badge == 'POPULAR' ? _ink : _blue,
                ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: _tint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _TimeLabel(time: departure, label: 'Departure'),
                ),
                const Icon(Icons.arrow_forward, color: _blue),
                Expanded(
                  child: _TimeLabel(
                    time: arrival,
                    label: 'Arrival',
                    alignEnd: true,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Icon(Icons.wifi, size: 20, color: Colors.black54),
              SizedBox(width: 12),
              Icon(Icons.power, size: 20, color: Colors.black54),
              SizedBox(width: 12),
              Icon(
                Icons.airline_seat_recline_extra,
                size: 20,
                color: Colors.black54,
              ),
              SizedBox(width: 12),
              Icon(Icons.ac_unit, size: 20, color: Colors.black54),
              Spacer(),
              Text(
                'Details  ⌄',
                style: TextStyle(color: _teal, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _Pill(
                label: '● $seatsLeft seats left',
                color: _amber,
                textColor: _ink,
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Text(
                    'all taxes incl.',
                    style: TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              FilledButton.icon(
                onPressed: onSelect,
                icon: const Icon(Icons.arrow_forward, size: 17),
                label: const Text('Select Seat'),
                style: FilledButton.styleFrom(
                  backgroundColor: _teal,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimeLabel extends StatelessWidget {
  const _TimeLabel({
    required this.time,
    required this.label,
    this.alignEnd = false,
  });

  final String time;
  final String label;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          time,
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.black54, fontSize: 12),
        ),
      ],
    );
  }
}

class _SeatButton extends StatelessWidget {
  const _SeatButton({
    required this.seat,
    required this.selected,
    required this.booked,
    required this.onTap,
  });

  final String seat;
  final bool selected;
  final bool booked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? _teal
        : (booked ? const Color(0xFFDCE1F7) : Colors.white);
    return SizedBox(
      width: 54,
      height: 43,
      child: OutlinedButton(
        onPressed: booked ? null : onTap,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: color,
          foregroundColor: selected ? Colors.white : _ink,
          side: BorderSide(color: selected ? _teal : const Color(0xFFDDE1EF)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          booked ? '×' : seat,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({
    required this.label,
    required this.controller,
    required this.hint,
    this.icon,
    this.keyboardType,
  });

  final String label;
  final TextEditingController controller;
  final String hint;
  final IconData? icon;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.black54,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: icon == null ? null : Icon(icon, color: _ink),
            filled: true,
            fillColor: _tint,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 13,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}

class _StopTile extends StatelessWidget {
  const _StopTile({
    required this.title,
    required this.place,
    required this.note,
    required this.icon,
  });

  final String title;
  final String place;
  final String note;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _tint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: _teal),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    color: _teal,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  place,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                Text(
                  note,
                  style: const TextStyle(color: Colors.black54, fontSize: 12),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => _message(context, 'Stop selection coming soon.'),
            child: const Text('Change'),
          ),
        ],
      ),
    );
  }
}

class _FareRow extends StatelessWidget {
  const _FareRow({required this.label, required this.value, this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: TextStyle(color: color ?? _ink)),
          ),
          Text(
            value,
            style: TextStyle(fontWeight: FontWeight.w700, color: color ?? _ink),
          ),
        ],
      ),
    );
  }
}

class _PaymentTile extends StatelessWidget {
  const _PaymentTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: selected ? const Color(0xFFE1E7FF) : _tint,
        borderRadius: BorderRadius.circular(14),
        child: ListTile(
          onTap: onTap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          leading: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(icon, color: _teal),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          subtitle: Text(subtitle),
          trailing: Icon(
            selected ? Icons.check_circle : Icons.circle_outlined,
            color: selected ? _teal : const Color(0xFFDCE1F7),
          ),
        ),
      ),
    );
  }
}

class _RouteField extends StatelessWidget {
  const _RouteField({
    required this.controller,
    required this.label,
    required this.icon,
    required this.color,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _tint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: label,
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InputTile extends StatelessWidget {
  const _InputTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _tint,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(icon, color: _teal),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PopularRouteCard extends StatelessWidget {
  const _PopularRouteCard({
    required this.from,
    required this.to,
    required this.info,
    required this.price,
    required this.onTap,
  });

  final String from;
  final String to;
  final String info;
  final String price;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$from  ↔  $to',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  info,
                  style: const TextStyle(color: Colors.black54, fontSize: 12),
                ),
                const SizedBox(height: 10),
                const Text(
                  '♿  Extra legroom available',
                  style: TextStyle(color: Colors.black54, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'Starts from',
                style: TextStyle(color: Colors.black54, fontSize: 12),
              ),
              Text(
                price,
                style: const TextStyle(
                  color: _teal,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              FilledButton.tonal(
                onPressed: onTap,
                child: const Text('Book Now'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CoachToggle extends StatelessWidget {
  const _CoachToggle({
    required this.coach,
    required this.onChanged,
    this.firstLabel = 'Intercity Coach',
    this.secondLabel = 'Local Express',
  });

  final bool coach;
  final ValueChanged<bool> onChanged;
  final String firstLabel;
  final String secondLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: _tint,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ToggleChoice(
              label: firstLabel,
              selected: coach,
              icon: Icons.directions_bus,
              onTap: () => onChanged(true),
            ),
          ),
          Expanded(
            child: _ToggleChoice(
              label: secondLabel,
              selected: !coach,
              icon: Icons.history,
              onTap: () => onChanged(false),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleChoice extends StatelessWidget {
  const _ToggleChoice({
    required this.label,
    required this.selected,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? _teal : Colors.transparent,
      borderRadius: BorderRadius.circular(26),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(26),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: selected ? Colors.white : _ink),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected ? Colors.white : _ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: _teal,
        labelStyle: TextStyle(
          color: selected ? Colors.white : _ink,
          fontWeight: FontWeight.w700,
        ),
        showCheckmark: false,
      ),
    );
  }
}

class _SeatLegend extends StatelessWidget {
  const _SeatLegend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: const Color(0xFFE0E3EF)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            color == _teal ? Icons.check : Icons.event_seat,
            size: 16,
            color: color == _teal ? Colors.white : _ink,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _AmenityTile extends StatelessWidget {
  const _AmenityTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return _Card(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        children: [
          Icon(icon, color: _teal),
          const SizedBox(height: 5),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
          ),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 11, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({
    required this.child,
    this.color = Colors.white,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final Color color;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _IconBubble extends StatelessWidget {
  const _IconBubble({required this.icon, this.color = Colors.white});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: color,
      foregroundColor: _teal,
      child: Icon(icon),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.color,
    required this.textColor,
  });

  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      style: FilledButton.styleFrom(
        backgroundColor: _teal,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        textStyle: const TextStyle(fontWeight: FontWeight.w800),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.selected, required this.onSelect});

  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selected,
      onDestinationSelected: onSelect,
      backgroundColor: Colors.white,
      indicatorColor: _tint,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
        NavigationDestination(
          icon: Icon(Icons.confirmation_number_outlined),
          label: 'My Trips',
        ),
        NavigationDestination(icon: Icon(Icons.alt_route), label: 'Routes'),
        NavigationDestination(
          icon: Icon(Icons.account_circle_outlined),
          label: 'Profile',
        ),
      ],
    );
  }
}

PreferredSizeWidget _brandBar(String title, {required VoidCallback onAccount}) {
  return AppBar(
    titleSpacing: 20,
    title: Row(
      children: [
        const _IconBubble(icon: Icons.directions_bus, color: _sky),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'TRANSITGO',
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 1,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ],
    ),
    actions: [
      IconButton(
        onPressed: onAccount,
        icon: const CircleAvatar(
          backgroundColor: _teal,
          radius: 19,
          child: Icon(Icons.person_outline, color: Colors.white),
        ),
      ),
      const SizedBox(width: 8),
    ],
  );
}

PreferredSizeWidget _pageBar(BuildContext context, String title) {
  return AppBar(
    leading: IconButton(
      onPressed: () => Navigator.of(context).maybePop(),
      icon: const Icon(Icons.arrow_back),
    ),
    title: Text(
      title,
      style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
    ),
    actions: [
      IconButton(
        onPressed: () => _message(context, 'Your profile'),
        icon: const CircleAvatar(
          backgroundColor: _teal,
          radius: 18,
          child: Icon(Icons.person_outline, color: Colors.white, size: 20),
        ),
      ),
      const SizedBox(width: 8),
    ],
  );
}

String _formatNumber(int value) {
  return value.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
}

void _message(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}
