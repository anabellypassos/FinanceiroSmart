import 'package:flutter/material.dart';


class AppColors {
static const Color primaryPurple = Color(0xFF6358B5); // O roxo do card principal}
static const Color secondaryPurple = Color(0xFF9181F4); // Roxo mais claro para detalhes
  static const Color background = Color(0xFFF8F9FE); // Fundo lavanda bem clarinho
  
  // Cores de Superfície (Cards e Itens)
  static const Color surface = Colors.white;
  static const Color cardShadow = Color(0x1A000000); // Sombra leve
  
  // Cores Semânticas (Para a IA e Feedback)
  static const Color alertRed = Color(0xFFFF5E5E); // Para "Você gasta muito com..."
  static const Color savingGreen = Color(0xFF27AE60); // Para "Você pode economizar..."
  static const Color insightOrange = Color(0xFFF2994A); // Para alertas de maior gasto
  static const Color trendBlue = Color(0xFF2D9CDB); // Para comparação de meses
  
  // Cores de Texto
  static const Color textPrimary = Color(0xFF2D3436); // Cinza quase preto para leitura
  static const Color textSecondary = Color(0xFF636E72); // Cinza para legendas
  static const Color textOnPrimary = Colors.white; // Texto dentro do card roxo
}
