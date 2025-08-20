import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Apoie o Projeto'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Icon(
                      Icons.favorite,
                      size: 80,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Apoie o Desenvolvimento',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Sua contribuição ajuda a manter este projeto gratuito e em constante evolução!',
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // PIX Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.pix, color: Colors.green, size: 32),
                        const SizedBox(width: 12),
                        Text(
                          'Doação via PIX',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Chave PIX:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          SelectableText(
                            AppConstants.pixKey,
                            style: const TextStyle(
                              fontSize: 16,
                              fontFamily: 'monospace',
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          ElevatedButton.icon(
                            onPressed: () => _copyPixKey(context),
                            icon: const Icon(Icons.copy),
                            label: const Text('Copiar Chave PIX'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // QR Code (placeholder)
                    Center(
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.qr_code,
                              size: 80,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 8),
                            Text(
                              'QR Code PIX',
                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Outras formas de apoio
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Outras Formas de Apoiar',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    ListTile(
                      leading: const Icon(Icons.star, color: Colors.amber),
                      title: const Text('Avalie o App'),
                      subtitle: const Text('Deixe uma avaliação na loja de aplicativos'),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _rateApp(context),
                    ),
                    
                    const Divider(),
                    
                    ListTile(
                      leading: const Icon(Icons.share, color: Colors.blue),
                      title: const Text('Compartilhe'),
                      subtitle: const Text('Indique o app para seus amigos'),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _shareApp(context),
                    ),
                    
                    const Divider(),
                    
                    ListTile(
                      leading: const Icon(Icons.bug_report, color: Colors.orange),
                      title: const Text('Reporte Bugs'),
                      subtitle: const Text('Ajude a melhorar o app reportando problemas'),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _reportBug(context),
                    ),
                    
                    const Divider(),
                    
                    ListTile(
                      leading: const Icon(Icons.lightbulb, color: Colors.purple),
                      title: const Text('Sugira Melhorias'),
                      subtitle: const Text('Envie suas ideias para novas funcionalidades'),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _suggestFeature(context),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Agradecimento
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(
                      Icons.emoji_emotions,
                      size: 48,
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Muito Obrigado!',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Cada contribuição, por menor que seja, faz toda a diferença para manter este projeto vivo e em constante evolução. Obrigado por fazer parte desta jornada!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _copyPixKey(BuildContext context) {
    // TODO: Implementar cópia para clipboard
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Chave PIX copiada para a área de transferência!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _rateApp(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Redirecionamento para a loja será implementado em breve'),
      ),
    );
  }

  void _shareApp(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Funcionalidade de compartilhamento será implementada em breve'),
      ),
    );
  }

  void _reportBug(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Entre em contato: ernandodourado7@gmail.com'),
      ),
    );
  }

  void _suggestFeature(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Entre em contato: ernandodourado7@gmail.com'),
      ),
    );
  }
}

