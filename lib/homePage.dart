import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'drawerpages/contacts.dart';
import 'drawerpages/dashboardPage.dart';

class HomePage1 extends StatefulWidget {
  const HomePage1({super.key});

  @override
  State<HomePage1> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage1> with TickerProviderStateMixin {
  var currentPage = DrawerSections.dashboard;
  late AnimationController _drawerAnimationController;
  late AnimationController _pageTransitionController;
  late Animation<double> _drawerAnimation;
  late Animation<Offset> _pageSlideAnimation;

  @override
  void initState() {
    super.initState();
    _drawerAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _pageTransitionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _drawerAnimation = CurvedAnimation(
      parent: _drawerAnimationController,
      curve: Curves.easeInOutCubic,
    );

    _pageSlideAnimation = Tween<Offset>(
      begin: const Offset(0.1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _pageTransitionController,
      curve: Curves.easeOutCubic,
    ));

    _pageTransitionController.forward();
  }

  @override
  void dispose() {
    _drawerAnimationController.dispose();
    _pageTransitionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget container;
    String pageTitle;

    switch (currentPage) {
      case DrawerSections.dashboard:
        container = DashboardPage();
        pageTitle = "Dashboard";
        break;
      case DrawerSections.contacts:
        container = ContactsPage();
        pageTitle = "Contacts";
        break;
      case DrawerSections.events:
        container = Container(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.event, size: 80, color: Colors.grey[400]),
                SizedBox(height: 16),
                Text("Events Page", style: TextStyle(fontSize: 24, color: Colors.grey[600])),
              ],
            ),
          ),
        );
        pageTitle = "Events";
        break;
      case DrawerSections.notes:
        container = Container(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.notes, size: 80, color: Colors.grey[400]),
                SizedBox(height: 16),
                Text("Notes Page", style: TextStyle(fontSize: 24, color: Colors.grey[600])),
              ],
            ),
          ),
        );
        pageTitle = "Notes";
        break;
      case DrawerSections.settings:
        container = Container(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.settings, size: 80, color: Colors.grey[400]),
                SizedBox(height: 16),
                Text("Settings Page", style: TextStyle(fontSize: 24, color: Colors.grey[600])),
              ],
            ),
          ),
        );
        pageTitle = "Settings";
        break;
      case DrawerSections.notifications:
        container = Container(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.notifications, size: 80, color: Colors.grey[400]),
                SizedBox(height: 16),
                Text("Notifications Page", style: TextStyle(fontSize: 24, color: Colors.grey[600])),
              ],
            ),
          ),
        );
        pageTitle = "Notifications";
        break;
      case DrawerSections.privacy_policy:
        container = Container(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.privacy_tip, size: 80, color: Colors.grey[400]),
                SizedBox(height: 16),
                Text("Privacy Policy", style: TextStyle(fontSize: 24, color: Colors.grey[600])),
              ],
            ),
          ),
        );
        pageTitle = "Privacy Policy";
        break;
      case DrawerSections.send_feedback:
        container = Container(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.feedback, size: 80, color: Colors.grey[400]),
                SizedBox(height: 16),
                Text("Send Feedback", style: TextStyle(fontSize: 24, color: Colors.grey[600])),
              ],
            ),
          ),
        );
        pageTitle = "Send Feedback";
        break;
    }

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: _buildModernAppBar(pageTitle),
      body: SlideTransition(
        position: _pageSlideAnimation,
        child: FadeTransition(
          opacity: _pageTransitionController,
          child: container,
        ),
      ),
      drawer: _buildStunningDrawer(),
    );
  }

  PreferredSizeWidget _buildModernAppBar(String title) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
      ),
      leading: Builder(
        builder: (context) => IconButton(
          icon: AnimatedContainer(
            duration: Duration(milliseconds: 200),
            child: Icon(
              Icons.menu_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
          onPressed: () {
            Scaffold.of(context).openDrawer();
            HapticFeedback.lightImpact();
          },
        ),
      ),
      title: AnimatedSwitcher(
        duration: Duration(milliseconds: 300),
        child: Text(
          title,
          key: ValueKey(title),
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.search, color: Colors.white, size: 20),
          ),
          onPressed: () {
            HapticFeedback.lightImpact();
          },
        ),
        SizedBox(width: 8),
      ],
    );
  }

  Widget _buildStunningDrawer() {
    return Drawer(
      elevation: 20,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2196F3),
              Color(0xFF21CBF3),
            ],
          ),
        ),
        child: Column(
          children: [
            _buildDrawerHeader(),
            Expanded(child: _buildDrawerList()),
            _buildDrawerFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerHeader() {
    return Container(
      height: 200,
      padding: EdgeInsets.only(top: 40, left: 20, right: 20, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Hero(
            tag: "profile_avatar",
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 15,
                    offset: Offset(0, 8),
                  ),
                ],
                image: DecorationImage(
                  image: AssetImage("assets/images/randomprofile.jpg"),
                  fit: BoxFit.cover,
                ),
                border: Border.all(
                  color: Colors.white,
                  width: 3,
                ),
              ),
            ),
          ),
          SizedBox(height: 15),
          Text(
            "Emily Cooper",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          Text(
            "emilyCoo789@email.com",
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerList() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: ListView(
        padding: EdgeInsets.only(top: 20),
        children: [
          _buildDrawerItem(1, "Dashboard", Icons.dashboard_rounded, Colors.blue),
          _buildDrawerItem(2, "Contacts", Icons.people_rounded, Colors.green),
          _buildDrawerItem(3, "Events", Icons.event_rounded, Colors.orange),
          _buildDrawerItem(4, "Notes", Icons.note_rounded, Colors.purple),

          Container(
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, Colors.grey[300]!, Colors.transparent],
              ),
            ),
          ),

          _buildDrawerItem(5, "Settings", Icons.settings_rounded, Colors.grey),
          _buildDrawerItem(6, "Notifications", Icons.notifications_rounded, Colors.red),

          Container(
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, Colors.grey[300]!, Colors.transparent],
              ),
            ),
          ),

          _buildDrawerItem(7, "Privacy Policy", Icons.privacy_tip_rounded, Colors.indigo),
          _buildDrawerItem(8, "Send Feedback", Icons.feedback_rounded, Colors.teal),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(int id, String title, IconData icon, Color iconColor) {
    bool isSelected = _getDrawerSectionFromId(id) == currentPage;

    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: isSelected
            ? LinearGradient(
          colors: [iconColor.withOpacity(0.1), iconColor.withOpacity(0.05)],
        )
            : null,
        boxShadow: isSelected
            ? [
          BoxShadow(
            color: iconColor.withOpacity(0.3),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {
            HapticFeedback.selectionClick();
            Navigator.pop(context);
            _changePage(_getDrawerSectionFromId(id));
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isSelected ? iconColor.withOpacity(0.2) : iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    size: 22,
                    color: isSelected ? iconColor : iconColor.withOpacity(0.7),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: isSelected ? iconColor : Colors.grey[700],
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                if (isSelected)
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: iconColor,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerFooter() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey[200]!, width: 1),
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: Colors.grey[600], size: 20),
          SizedBox(width: 10),
          Text(
            "Version 1.0.0",
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          Spacer(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF667eea), Color(0xFF764ba2)],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              "Pro",
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  DrawerSections _getDrawerSectionFromId(int id) {
    switch (id) {
      case 1: return DrawerSections.dashboard;
      case 2: return DrawerSections.contacts;
      case 3: return DrawerSections.events;
      case 4: return DrawerSections.notes;
      case 5: return DrawerSections.settings;
      case 6: return DrawerSections.notifications;
      case 7: return DrawerSections.privacy_policy;
      case 8: return DrawerSections.send_feedback;
      default: return DrawerSections.dashboard;
    }
  }

  void _changePage(DrawerSections newPage) {
    setState(() {
      currentPage = newPage;
    });

    _pageTransitionController.reset();
    _pageTransitionController.forward();
  }
}

enum DrawerSections {
  dashboard,
  contacts,
  events,
  notes,
  settings,
  notifications,
  privacy_policy,
  send_feedback,
}