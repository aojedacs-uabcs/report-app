import 'package:flutter/widgets.dart';
import 'package:report_app/widgets/custom_button.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFFFFFF), // Fondo blanco
      child: SafeArea(
        child: Column(
          children: [
            // Header del feed
            _buildHeader(context),
            
            // Lista de publicaciones
            Expanded(
              child: _buildFeedList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: const BoxDecoration(
        color: Color(0xFFFFFFFF),
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE0E0E0),
            width: 1.0,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Reportes',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF212121), // Negro 87%
            ),
          ),
          // Botón para agregar nueva publicación
          GestureDetector(
            onTap: () {
              _showAddPostDialog(context);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF2196F3), // Azul
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '+ Agregar',
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedList() {
    // Datos de ejemplo para las publicaciones
    final posts = [
      {
        'user': 'Ana García',
        'location': 'Centro de la ciudad',
        'image': '📸', // Emoji como placeholder de imagen
        'description': 'Problema con el alumbrado público en la calle principal',
        'time': 'Hace 2 horas',
      },
      {
        'user': 'Carlos Mendoza',
        'location': 'Parque Central',
        'image': '🌳', // Emoji como placeholder de imagen
        'description': 'Basura acumulada en los contenedores del parque',
        'time': 'Hace 4 horas',
      },
      {
        'user': 'María López',
        'location': 'Avenida Principal',
        'image': '🚧', // Emoji como placeholder de imagen
        'description': 'Bache grande que necesita reparación urgente',
        'time': 'Hace 6 horas',
      },
      {
        'user': 'José Ramírez',
        'location': 'Plaza de Armas',
        'image': '💡', // Emoji como placeholder de imagen
        'description': 'Semáforo descompuesto causando tráfico',
        'time': 'Hace 1 día',
      },
      {
        'user': 'Laura Sánchez',
        'location': 'Mercado Municipal',
        'image': '🚿', // Emoji como placeholder de imagen
        'description': 'Fuga de agua en la tubería principal',
        'time': 'Hace 1 día',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return _buildPostCard(post);
      },
    );
  }

  Widget _buildPostCard(Map<String, String> post) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE0E0E0),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withOpacity(0.05),
            offset: const Offset(0, 2),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header del post (usuario y ubicación)
          Row(
            children: [
              // Avatar del usuario (usando emoji como placeholder)
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF2196F3).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text(
                    '👤',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post['user']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF212121),
                      ),
                    ),
                    Text(
                      post['location']!,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF757575),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                post['time']!,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF757575),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Imagen del post
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: const Color(0xFFE0E0E0),
                width: 1.0,
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    post['image']!,
                    style: const TextStyle(fontSize: 48),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Imagen del reporte',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF757575),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          
          // Descripción del post
          Text(
            post['description']!,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF212121),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          
          // Botones de acción
          Row(
            children: [
              _buildActionButton('👍', 'Me gusta', () {}),
              const SizedBox(width: 16),
              _buildActionButton('💬', 'Comentar', () {}),
              const SizedBox(width: 16),
              _buildActionButton('📤', 'Compartir', () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(icon, style: const TextStyle(fontSize: 14)),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF757575),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddPostDialog(BuildContext context) {
    // Crear un overlay para simular un dialog sin usar Material
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: const Color(0x80000000),
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Center(
          child: Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Agregar Nueva Publicación',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF212121),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Esta funcionalidad estará disponible próximamente.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF757575),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                CustomButton(
                  texto: 'Entendido',
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}