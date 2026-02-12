import 'package:flutter/material.dart';
import 'doctor_details_screen.dart';

class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Map<String, dynamic>> doctors = [
      {
        "name": "Dr. Smith",
        "specialty": "Cardiologist",
        "rating": 4.9,
        "experience": "15 years",
        "description":
            "Dr. Smith is a senior cardiologist specializing in heart diseases and preventive care.",
        "color": Colors.red,
      },
      {
        "name": "Dr. Lisa",
        "specialty": "Dermatologist",
        "rating": 4.7,
        "experience": "12 years",
        "description":
            "Dr. Lisa treats skin, hair, and nail disorders using advanced dermatology techniques.",
        "color": Colors.green,
      },
      {
        "name": "Dr. Kumar",
        "specialty": "Neurologist",
        "rating": 4.8,
        "experience": "18 years",
        "description":
            "Dr. Kumar is an expert in neurological disorders related to brain and nerves.",
        "color": Colors.purple,
      },
      {
        "name": "Dr. John",
        "specialty": "Orthopedic",
        "rating": 4.6,
        "experience": "10 years",
        "description":
            "Dr. John specializes in bone, joint, and sports injury treatments.",
        "color": Colors.orange,
      },
    ];

  List<Map<String, dynamic>> get _filteredDoctors {
    final trimmedQuery = _searchQuery.trim();
    if (trimmedQuery.isEmpty) {
      return doctors;
    }
    
    final query = trimmedQuery.toLowerCase();
    
    return doctors.where((doctor) {
      // Get name and specialty, convert to lowercase and normalize
      final name = doctor["name"].toString().toLowerCase().trim();
      final specialty = doctor["specialty"].toString().toLowerCase().trim();
      
      // Check if query is contained in name or specialty
      // This handles:
      // - "smith" matches "dr. smith"
      // - "lisa" matches "dr. lisa"  
      // - "kumar" matches "dr. kumar"
      // - "john" matches "dr. john"
      // - "cardio" matches "cardiologist"
      // - "derma" matches "dermatologist"
      // - "neuro" matches "neurologist"
      // - "ortho" matches "orthopedic"
      
      final nameMatch = name.contains(query);
      final specialtyMatch = specialty.contains(query);
      
      return nameMatch || specialtyMatch;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade50.withOpacity(0.3),
              Colors.grey.shade50,
              Colors.white,
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Find and book specialist doctors",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Consult with top-rated medical experts",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.search_rounded,
                          color: Colors.blue.shade700, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          onChanged: (value) {
                            setState(() {
                              _searchQuery = value;
                            });
                          },
                          decoration: InputDecoration(
                            hintText: "Search for doctors, specialties...",
                            hintStyle:
                                TextStyle(color: Colors.grey.shade500),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      if (_searchQuery.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.clear, size: 20),
                          color: Colors.grey.shade600,
                          onPressed: () {
                            setState(() {
                              _searchController.clear();
                              _searchQuery = '';
                            });
                          },
                        ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: Icon(Icons.filter_list_rounded,
                            color: Colors.blue.shade700, size: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Top Specialists",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Row(
                      children: [
                        Text("See All",
                            style: TextStyle(
                                color: Colors.blue.shade700,
                                fontWeight: FontWeight.w600)),
                        const SizedBox(width: 4),
                        Icon(Icons.arrow_forward_ios_rounded,
                            color: Colors.blue.shade700, size: 14),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _filteredDoctors.isEmpty && _searchQuery.trim().isNotEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.person_search,
                            size: 80,
                            color: Colors.grey.withOpacity(0.4),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            "No doctors found",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey.withOpacity(0.7),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Try searching with a different name or specialty",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.withOpacity(0.5),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      itemCount: _filteredDoctors.length,
                      itemBuilder: (context, index) {
                        final doctor = _filteredDoctors[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DoctorDetailsScreen(doctor: doctor),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Card(
                        margin: EdgeInsets.zero,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      doctor['color'].withOpacity(0.9),
                                      doctor['color'].withOpacity(0.5),
                                    ],
                                  ),
                                ),
                                child: const Icon(Icons.person,
                                    size: 36, color: Colors.white),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(doctor['name'],
                                        style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700)),
                                    const SizedBox(height: 6),
                                    Text(doctor['specialty'],
                                        style: TextStyle(
                                            color: Colors.grey.shade700)),
                                  ],
                                ),
                              ),
                              Icon(Icons.arrow_forward_ios_rounded,
                                  color: Colors.blue.shade700, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ),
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
}
