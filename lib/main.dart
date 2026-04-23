import 'package:flutter/material.dart';

void main() {
  runApp(const TicketApp());
}

class TicketApp extends StatelessWidget {
  const TicketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ArenaPass',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF06111F),
        useMaterial3: true,
      ),
      home: const TicketFormScreen(),
    );
  }
}

class TicketFormScreen extends StatefulWidget {
  const TicketFormScreen({super.key});

  @override
  State<TicketFormScreen> createState() => _TicketFormScreenState();
}

class _TicketFormScreenState extends State<TicketFormScreen> {
  final TextEditingController nameController = TextEditingController();

  String selectedGame = 'Palmeiras vs Corinthians';
  String selectedTicketType = 'Arquibancada';

  bool estacionamento = false;
  bool lanche = false;
  bool camisa = false;
  bool vipLounge = false;
  bool torcidaCasa = true;

  double quantidade = 1;

  double getTicketPrice(String tipo) {
    if (tipo == 'Arquibancada') return 50;
    if (tipo == 'Cadeira') return 90;
    if (tipo == 'Camarote') return 160;
    return 0;
  }

  double calculateTicketOnly() {
    return getTicketPrice(selectedTicketType) * quantidade;
  }

  double calculateServices() {
    double total = 0;

    if (estacionamento) total += 25;
    if (lanche) total += 20;
    if (camisa) total += 70;
    if (vipLounge) total += 90;

    return total;
  }

  double calculateTotal() {
    return calculateTicketOnly() + calculateServices();
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF06111F),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Row(
                children: [
                  Icon(Icons.sports_soccer, size: 32, color: Colors.white),
                  SizedBox(width: 10),
                  Text(
                    'ArenaPass',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      icon: Icons.person_outline,
                      title: 'Dados do torcedor',
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        hintText: 'Digite seu nome completo',
                        prefixIcon: const Icon(Icons.badge_outlined),
                        filled: true,
                        fillColor: const Color(0xFF142443),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      icon: Icons.sports_soccer,
                      title: 'Selecione a partida',
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: selectedGame,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF142443),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Palmeiras vs Corinthians',
                          child: Text('Palmeiras vs Corinthians'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            selectedGame = value;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF142443),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InfoText('Estádio: Allianz Parque'),
                          SizedBox(height: 6),
                          InfoText('Data: 20/04/2026'),
                          SizedBox(height: 6),
                          InfoText('Horário: 16:00'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      icon: Icons.groups_2_outlined,
                      title: 'Torcida',
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Visitante'),
                        Switch(
                          value: torcidaCasa,
                          onChanged: (value) {
                            setState(() {
                              torcidaCasa = value;

                              if (!torcidaCasa) {
                                estacionamento = false;
                                camisa = false;
                                vipLounge = false;
                              }
                            });
                          },
                        ),
                        const Text('Casa'),
                      ],
                    ),
                  ],
                ),
              ),

              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      icon: Icons.confirmation_num_outlined,
                      title: 'Tipo de ingresso',
                    ),
                    const SizedBox(height: 12),
                    TicketTypeCard(
                      title: 'Arquibancada',
                      subtitle: 'Acesso padrão • R\$ 50.00',
                      selected: selectedTicketType == 'Arquibancada',
                      onTap: () {
                        setState(() {
                          selectedTicketType = 'Arquibancada';
                        });
                      },
                    ),
                    TicketTypeCard(
                      title: 'Cadeira',
                      subtitle: 'Mais conforto • R\$ 90.00',
                      selected: selectedTicketType == 'Cadeira',
                      onTap: () {
                        setState(() {
                          selectedTicketType = 'Cadeira';
                        });
                      },
                    ),
                    TicketTypeCard(
                      title: 'Camarote',
                      subtitle: 'Experiência premium • R\$ 160.00',
                      selected: selectedTicketType == 'Camarote',
                      onTap: () {
                        setState(() {
                          selectedTicketType = 'Camarote';
                        });
                      },
                    ),
                  ],
                ),
              ),

              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      icon: Icons.shopping_bag_outlined,
                      title: 'Serviços adicionais',
                    ),
                    const SizedBox(height: 12),
                    ServiceTile(
                      title: 'Estacionamento',
                      subtitle: 'Acesso ao estacionamento oficial • R\$ 25.00',
                      value: estacionamento,
                      enabled: torcidaCasa,
                      onChanged: (value) {
                        setState(() {
                          estacionamento = value!;
                        });
                      },
                    ),
                    ServiceTile(
                      title: 'Lanche',
                      subtitle: 'Combo rápido para o intervalo • R\$ 20.00',
                      value: lanche,
                      enabled: true,
                      onChanged: (value) {
                        setState(() {
                          lanche = value!;
                        });
                      },
                    ),
                    ServiceTile(
                      title: 'Camisa oficial',
                      subtitle: 'Produto do time selecionado • R\$ 70.00',
                      value: camisa,
                      enabled: torcidaCasa,
                      onChanged: (value) {
                        setState(() {
                          camisa = value!;
                        });
                      },
                    ),
                    ServiceTile(
                      title: 'VIP Lounge',
                      subtitle: 'Acesso à área exclusiva • R\$ 90.00',
                      value: vipLounge,
                      enabled: torcidaCasa,
                      onChanged: (value) {
                        setState(() {
                          vipLounge = value!;
                        });
                      },
                    ),
                  ],
                ),
              ),

              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      icon: Icons.confirmation_number_outlined,
                      title: 'Quantidade de ingressos',
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${quantidade.toInt()} ingresso(s)',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Slider(
                      value: quantidade,
                      min: 1,
                      max: 5,
                      divisions: 4,
                      activeColor: const Color(0xFF52E59A),
                      onChanged: (value) {
                        setState(() {
                          quantidade = value;
                        });
                      },
                    ),
                  ],
                ),
              ),

              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      icon: Icons.receipt_long_outlined,
                      title: 'Resumo parcial',
                    ),
                    const SizedBox(height: 12),
                    PriceRow(
                      label: 'Ingresso',
                      value: 'R\$ ${calculateTicketOnly().toStringAsFixed(2)}',
                    ),
                    const SizedBox(height: 6),
                    PriceRow(
                      label: 'Serviços',
                      value: 'R\$ ${calculateServices().toStringAsFixed(2)}',
                    ),
                    const Divider(height: 24, color: Colors.white24),
                    PriceRow(
                      label: 'Total',
                      value: 'R\$ ${calculateTotal().toStringAsFixed(2)}',
                      isTotal: true,
                    ),
                  ],
                ),
              ),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF56C85B),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SummaryScreen(
                          nome: nameController.text,
                          jogo: selectedGame,
                          ingresso: selectedTicketType,
                          quantidade: quantidade.toInt(),
                          torcidaCasa: torcidaCasa,
                          estacionamento: estacionamento,
                          lanche: lanche,
                          camisa: camisa,
                          vipLounge: vipLounge,
                          total: calculateTotal(),
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'GERAR INGRESSO',
                    style: TextStyle(fontWeight: FontWeight.bold),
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

class SummaryScreen extends StatelessWidget {
  final String nome;
  final String jogo;
  final String ingresso;
  final int quantidade;
  final bool torcidaCasa;
  final bool estacionamento;
  final bool lanche;
  final bool camisa;
  final bool vipLounge;
  final double total;

  const SummaryScreen({
    super.key,
    required this.nome,
    required this.jogo,
    required this.ingresso,
    required this.quantidade,
    required this.torcidaCasa,
    required this.estacionamento,
    required this.lanche,
    required this.camisa,
    required this.vipLounge,
    required this.total,
  });

  String getServicos() {
    List<String> servicos = [];

    if (estacionamento) servicos.add('Estacionamento');
    if (lanche) servicos.add('Lanche');
    if (camisa) servicos.add('Camisa oficial');
    if (vipLounge) servicos.add('VIP Lounge');

    if (servicos.isEmpty) {
      return 'Nenhum serviço adicional';
    }

    return servicos.join(', ');
  }

  Widget infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 95,
            child: Text(label, style: const TextStyle(color: Colors.black54)),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF06111F),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF0F8F3D), Color(0xFF2576B8)],
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(24),
                          topRight: Radius.circular(24),
                        ),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'PARTIDA',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'images/palmeiras.png',
                                width: 60,
                                height: 60,
                              ),
                              const SizedBox(width: 14),
                              const Text(
                                'VS',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Image.asset(
                                'images/corinthians.png',
                                width: 60,
                                height: 60,
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Center(
                                  child: Text(
                                    'Palmeiras',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    'Corinthians',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        children: [
                          infoRow(
                            'Torcedor',
                            nome.isEmpty ? 'Não informado' : nome,
                          ),
                          infoRow('Partida', jogo),
                          infoRow('Estádio', 'Allianz Parque'),
                          infoRow('Data', '20/04/2026'),
                          infoRow('Horário', '16:00'),
                          infoRow('Setor', ingresso),
                          infoRow(
                            'Torcida',
                            torcidaCasa ? 'Casa' : 'Visitante',
                          ),
                          infoRow('Quantidade', '$quantidade'),
                          infoRow('Extras', getServicos()),
                          const SizedBox(height: 16),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: const Color(0xFF081733),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  'VALOR TOTAL',
                                  style: TextStyle(color: Colors.white70),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'R\$ ${total.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    color: Color(0xFF52E59A),
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),
                          Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F3F3),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.qr_code_2,
                              size: 90,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Apresente este ingresso na entrada',
                            style: TextStyle(color: Colors.black87),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Código: FUT-2026-001',
                            style: TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white24),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'VOLTAR AO FORMULÁRIO',
                    style: TextStyle(fontWeight: FontWeight.bold),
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

class SectionCard extends StatelessWidget {
  final Widget child;

  const SectionCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1B34),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1C2C4A)),
      ),
      child: child,
    );
  }
}

class SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;

  const SectionTitle({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF52E59A)),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class TicketTypeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  const TicketTypeCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF142443),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFF52E59A) : const Color(0xFF213555),
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected ? const Color(0xFF52E59A) : Colors.white70,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final bool enabled;
  final ValueChanged<bool?> onChanged;

  const ServiceTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF142443),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF213555)),
      ),
      child: CheckboxListTile(
        value: value,
        onChanged: enabled ? onChanged : null,
        controlAffinity: ListTileControlAffinity.trailing,
        title: Text(
          title,
          style: TextStyle(
            color: enabled ? Colors.white : Colors.white38,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: enabled ? Colors.white70 : Colors.white30),
        ),
      ),
    );
  }
}

class PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const PriceRow({
    super.key,
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 18 : 15,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 22 : 15,
            fontWeight: FontWeight.bold,
            color: isTotal ? const Color(0xFF52E59A) : Colors.white,
          ),
        ),
      ],
    );
  }
}

class InfoText extends StatelessWidget {
  final String text;

  const InfoText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
    );
  }
}
