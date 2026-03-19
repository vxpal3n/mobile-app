import 'package:flutter/material.dart';

class DashboardQuickActions extends StatelessWidget {
  final VoidCallback onMahasiswaTap;
  final VoidCallback onDosenTap;
  final VoidCallback onAktifTap;

  const DashboardQuickActions({
    super.key,
    required this.onMahasiswaTap,
    required this.onDosenTap,
    required this.onAktifTap,
  });

  Widget _actionButton(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            children: [
              Icon(icon, size: 28, color: Theme.of(context).primaryColor),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Row(
      children: [

        _actionButton(
          context,
          Icons.school_rounded,
          "Mahasiswa",
          onMahasiswaTap,
        ),

        const SizedBox(width: 12),

        _actionButton(
          context,
          Icons.people_outline_rounded,
          "Dosen",
          onDosenTap,
        ),

        const SizedBox(width: 12),

        _actionButton(
          context,
          Icons.person_outline_rounded,
          "Aktif",
          onAktifTap,
        ),
      ],
    );
  }
}