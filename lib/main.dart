import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const IgrejaApp());

class LinksIgreja {
  static const instagram = 'https://www.instagram.com/batistadapalavra';
  static const youtube = 'https://www.youtube.com/@igrejabatistadapalavra';
  static const spotifyArtista =
      'https://open.spotify.com/intl-pt/artist/7vheLFPM4g9go1SIg60hob?si=Pb6SsaEsQpuSUkiS0oEFGQ&nd=1&dlsi=8f230c24a1884ae1';
  static const spotifyPodcast =
      'https://open.spotify.com/show/7nHM4QlDz9zwsYSN6lWkiL?si=-D_CM9syRz2Fp1c6CB-eAg&nd=1&dlsi=3774cd77a5994298';
  static const appleMusic =
      'https://music.apple.com/us/artist/igreja-batista-da-palavra/1663110437';

  static const whatsapp = '+55 11 99666-6871';
  static const email = 'contato@ibpalavra.com.br';
  static const endereco = 'Rua Turiassu, 734 - Perdizes, São Paulo/SP';
}

Future<void> copiarTexto(
  BuildContext context,
  String titulo,
  String valor,
) async {
  await Clipboard.setData(ClipboardData(text: valor));
  if (context.mounted) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$titulo copiado!')));
  }
}

class IgrejaApp extends StatelessWidget {
  const IgrejaApp({super.key});

  static const azulPetroleo = Color(0xFF0F3D5E);
  static const verdeAzulado = Color(0xFF3E7C7E);
  static const fundoClaro = Color(0xFFF4F7F9);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Igreja Batista da Palavra',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: fundoClaro,
        colorScheme: ColorScheme.fromSeed(
          seedColor: azulPetroleo,
          primary: azulPetroleo,
          secondary: verdeAzulado,
          surface: Colors.white,
        ),
      ),
      home: const TelaPrincipal(),
    );
  }
}

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  int _indice = 0;

  void _irParaAba(int indice) => setState(() => _indice = indice);

  @override
  Widget build(BuildContext context) {
    final telas = [
      TelaInicio(onIrParaAgenda: () => _irParaAba(1)),
      const TelaAgenda(),
      const TelaAvisos(),
      const TelaMais(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 1,
        title: Row(
          children: [
            SizedBox(
              width: 30,
              height: 30,
              child: CustomPaint(
                painter: SimboloLivroCruzPainter(cor: IgrejaApp.azulPetroleo),
              ),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'IGREJA BATISTA DA PALAVRA',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                      color: IgrejaApp.azulPetroleo,
                    ),
                  ),
                  Text(
                    'HÁ UMA IGREJA EM MINHA VIDA',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                      color: IgrejaApp.verdeAzulado,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: telas[_indice],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: _irParaAba,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today),
            label: 'Agenda',
          ),
          NavigationDestination(
            icon: Icon(Icons.campaign_outlined),
            selectedIcon: Icon(Icons.campaign),
            label: 'Avisos',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view),
            label: 'Mais',
          ),
        ],
      ),
    );
  }
}

class TelaInicio extends StatelessWidget {
  final VoidCallback onIrParaAgenda;

  const TelaInicio({super.key, required this.onIrParaAgenda});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [IgrejaApp.verdeAzulado, IgrejaApp.azulPetroleo],
            ),
          ),
          child: Column(
            children: [
              SizedBox(
                width: 64,
                height: 64,
                child: CustomPaint(
                  painter: SimboloLivroCruzPainter(cor: Colors.white),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'PRÓXIMO CULTO',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'CULTO DE DOMINGO',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Domingo às 10h30 • EBD às 09h',
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 14),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: IgrejaApp.azulPetroleo,
                ),
                onPressed: onIrParaAgenda,
                child: const Text('Ver programação completa'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          color: Colors.white,
          child: ListTile(
            leading: const Icon(
              Icons.child_care,
              color: IgrejaApp.azulPetroleo,
              size: 30,
            ),
            title: const Text(
              'Cadastro de Criança na Sala do Ministério',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text(
              'Dados da criança, responsáveis, telefone e observações',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TelaCadastroCrianca()),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Conteúdos da igreja',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: IgrejaApp.azulPetroleo,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Card(
                color: Colors.white,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TelaCultos()),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.smart_display,
                          color: IgrejaApp.azulPetroleo,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Cultos',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          'YouTube • @igrejabatistadapalavra',
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Card(
                color: Colors.white,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TelaPodcast()),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.podcasts, color: IgrejaApp.verdeAzulado),
                        SizedBox(height: 8),
                        Text(
                          'Podcast',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          'Spotify • Mensagens em áudio',
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Card(
          color: Colors.white,
          child: ListTile(
            leading: const Icon(
              Icons.music_note,
              color: IgrejaApp.azulPetroleo,
            ),
            title: const Text(
              'Louvor e Redes Oficiais',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Instagram, Spotify e Apple Music'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TelaCanaisOficiais()),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Fale conosco e endereço',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: IgrejaApp.azulPetroleo,
          ),
        ),
        const SizedBox(height: 10),
        Card(
          color: Colors.white,
          child: Column(
            children: [
              ListTile(
                leading: const Icon(
                  Icons.phone_in_talk,
                  color: IgrejaApp.verdeAzulado,
                ),
                title: const Text(
                  'WhatsApp: ${LinksIgreja.whatsapp}',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text('Toque para copiar o número'),
                trailing: const Icon(Icons.copy, size: 18),
                onTap: () =>
                    copiarTexto(context, 'WhatsApp', LinksIgreja.whatsapp),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(
                  Icons.mail_outline,
                  color: IgrejaApp.verdeAzulado,
                ),
                title: const Text(
                  LinksIgreja.email,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text('Toque para copiar o e-mail'),
                trailing: const Icon(Icons.copy, size: 18),
                onTap: () => copiarTexto(context, 'E-mail', LinksIgreja.email),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(
                  Icons.location_on_outlined,
                  color: IgrejaApp.azulPetroleo,
                ),
                title: const Text(
                  'Rua Turiassu, 734 • Perdizes',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  'São Paulo/SP • Toque para copiar o endereço',
                ),
                trailing: const Icon(Icons.copy, size: 18),
                onTap: () =>
                    copiarTexto(context, 'Endereço', LinksIgreja.endereco),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class TelaCanaisOficiais extends StatelessWidget {
  const TelaCanaisOficiais({super.key});

  @override
  Widget build(BuildContext context) {
    const canais = [
      (Icons.phone_in_talk_outlined, 'WhatsApp', LinksIgreja.whatsapp),
      (Icons.mail_outline, 'E-mail', LinksIgreja.email),
      (Icons.location_on_outlined, 'Endereço', LinksIgreja.endereco),
      (
        Icons.camera_alt_outlined,
        'Instagram (@batistadapalavra)',
        LinksIgreja.instagram,
      ),
      (
        Icons.smart_display_outlined,
        'YouTube (@igrejabatistadapalavra)',
        LinksIgreja.youtube,
      ),
      (
        Icons.podcasts_outlined,
        'Podcast no Spotify',
        LinksIgreja.spotifyPodcast,
      ),
      (Icons.album_outlined, 'Louvor no Spotify', LinksIgreja.spotifyArtista),
      (
        Icons.music_note_outlined,
        'Louvor no Apple Music',
        LinksIgreja.appleMusic,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Contato e Canais Oficiais')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: canais.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final (icone, titulo, valor) = canais[i];
          return Card(
            color: Colors.white,
            child: ListTile(
              leading: Icon(icone, color: IgrejaApp.azulPetroleo),
              title: Text(
                titulo,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                valor,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.copy),
              onTap: () => copiarTexto(context, titulo, valor),
            ),
          );
        },
      ),
    );
  }
}

class TelaCadastroCrianca extends StatefulWidget {
  const TelaCadastroCrianca({super.key});

  @override
  State<TelaCadastroCrianca> createState() => _TelaCadastroCriancaState();
}

class _TelaCadastroCriancaState extends State<TelaCadastroCrianca> {
  final _criancaCtrl = TextEditingController();
  final _idadeCtrl = TextEditingController();
  final _responsaveisCtrl = TextEditingController();
  final _telefoneCtrl = TextEditingController();
  final _obsCtrl = TextEditingController();

  final List<dynamic> _registros = [];

  void _registrar() {
    if (_criancaCtrl.text.trim().isEmpty ||
        _responsaveisCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Informe ao menos o nome da criança e dos responsáveis.',
          ),
        ),
      );
      return;
    }

    setState(() {
      _registros.insert(0, {
        'crianca': _criancaCtrl.text.trim(),
        'idade': _idadeCtrl.text.trim().isEmpty
            ? 'Idade não informada'
            : '${_idadeCtrl.text.trim()} anos',
        'responsaveis': _responsaveisCtrl.text.trim(),
        'telefone': _telefoneCtrl.text.trim().isEmpty
            ? 'Sem telefone'
            : _telefoneCtrl.text.trim(),
        'obs': _obsCtrl.text.trim().isEmpty
            ? 'Nenhuma observação'
            : _obsCtrl.text.trim(),
      });
      _criancaCtrl.clear();
      _idadeCtrl.clear();
      _responsaveisCtrl.clear();
      _telefoneCtrl.clear();
      _obsCtrl.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Criança cadastrada na sala do ministério!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sala do Ministério Infantil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _criancaCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Nome da criança',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _idadeCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Idade',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _responsaveisCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Nome dos pais ou responsáveis',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _telefoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Telefone de contato',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _obsCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Observações (alergias, doenças, cuidados)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _registrar,
                      child: const Text('Cadastrar criança'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_registros.isNotEmpty) ...[
            const SizedBox(height: 16),
            const Text(
              'Crianças registradas nesta sessão',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            ..._registros.map(
              (item) => Card(
                color: Colors.white,
                child: ListTile(
                  leading: const Icon(
                    Icons.child_care,
                    color: IgrejaApp.azulPetroleo,
                  ),
                  title: Text(
                    '${item['crianca']} (${item['idade']})',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Responsáveis: ${item['responsaveis']} • ${item['telefone']}\nObs: ${item['obs']}',
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class TelaAgenda extends StatelessWidget {
  const TelaAgenda({super.key});

  @override
  Widget build(BuildContext context) {
    const compromissos = [
      ('DOM', '09h00', 'EBD', 'Escola Bíblica Dominical'),
      ('DOM', '10h30', 'Culto', 'Culto de Domingo'),
      ('QUA', '20h00', 'Estudo Bíblico', 'Encontro de quarta-feira'),
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ...compromissos.map((c) {
          final (dia, hora, titulo, descricao) = c;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              color: Colors.white,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color(0x1A0F3D5E),
                  foregroundColor: IgrejaApp.azulPetroleo,
                  child: Text(
                    dia,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  titulo,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('$hora • $descricao'),
              ),
            ),
          );
        }),
        Card(
          color: Colors.white,
          child: ListTile(
            leading: const Icon(
              Icons.location_on,
              color: IgrejaApp.azulPetroleo,
            ),
            title: const Text(
              'Local dos Encontros',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text(LinksIgreja.endereco),
            trailing: const Icon(Icons.copy),
            onTap: () => copiarTexto(context, 'Endereço', LinksIgreja.endereco),
          ),
        ),
      ],
    );
  }
}

class TelaAvisos extends StatelessWidget {
  const TelaAvisos({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Card(
          color: Colors.white,
          child: ListTile(
            leading: Icon(Icons.menu_book, color: IgrejaApp.azulPetroleo),
            title: Text(
              'EBD aos domingos às 09h',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Logo em seguida, às 10h30, acontece o Culto.'),
          ),
        ),
        const SizedBox(height: 10),
        const Card(
          color: Colors.white,
          child: ListTile(
            leading: Icon(Icons.groups, color: IgrejaApp.verdeAzulado),
            title: Text(
              'Estudo Bíblico às quartas às 20h',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Participe presencialmente e acompanhe o podcast.'),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          color: Colors.white,
          child: ListTile(
            leading: const Icon(
              Icons.camera_alt_outlined,
              color: IgrejaApp.azulPetroleo,
            ),
            title: const Text(
              'Instagram Oficial (@batistadapalavra)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Acompanhe novidades e recados da igreja'),
            trailing: const Icon(Icons.copy),
            onTap: () =>
                copiarTexto(context, 'Instagram', LinksIgreja.instagram),
          ),
        ),
      ],
    );
  }
}

class TelaMais extends StatelessWidget {
  const TelaMais({super.key});

  @override
  Widget build(BuildContext context) {
    final secoes = [
      (
        Icons.people,
        'Diretório de Membros',
        'Nome, nascimento, telefone, bairro e cidade',
        const TelaDiretorioMembros(),
      ),
      (
        Icons.person_add_alt_1,
        'Cadastro de Visitantes',
        'Registrar novos visitantes',
        const TelaCadastroVisitantes(),
      ),
      (
        Icons.search,
        'Achados e Perdidos',
        'Objetos encontrados na igreja',
        const TelaAchadosPerdidos(),
      ),
      (
        Icons.diversity_3,
        'Ministérios',
        'Presbitério, Diaconia, Louvor, Infantil e mais',
        const TelaMinisterios(),
      ),
      (
        Icons.how_to_reg,
        'Inscrições (Ministérios e Membresia)',
        'Inscreva-se em ministérios ou membresia',
        const TelaInscricoes(),
      ),
      (
        Icons.library_books,
        'Indicações de Leitura',
        'Livros recomendados pela liderança',
        const TelaIndicacoesLeitura(),
      ),
      (
        Icons.savings,
        'Finanças',
        'Meta de ofertas, valor arrecadado e Pix',
        const TelaFinancas(),
      ),
      (
        Icons.contact_phone_outlined,
        'Fale Conosco, Endereço e Redes',
        'WhatsApp, e-mail, Rua Turiassu 734 e links oficiais',
        const TelaCanaisOficiais(),
      ),
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: secoes.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        final (icone, titulo, subtitulo, destino) = secoes[i];
        return Card(
          color: Colors.white,
          child: ListTile(
            leading: Icon(icone, color: IgrejaApp.azulPetroleo),
            title: Text(
              titulo,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(subtitulo),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => destino),
            ),
          ),
        );
      },
    );
  }
}

class TelaCultos extends StatelessWidget {
  const TelaCultos({super.key});

  @override
  Widget build(BuildContext context) {
    final cultos = [
      ('Culto de Domingo • 10h30', 'A centralidade da Palavra'),
      ('Estudo Bíblico • Quarta 20h', 'Fundamentos da fé cristã'),
      ('EBD • Domingo 09h', 'Crescimento na doutrina e comunhão'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Cultos')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(
                Icons.smart_display,
                color: IgrejaApp.azulPetroleo,
              ),
              title: const Text(
                'Canal no YouTube (@igrejabatistadapalavra)',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text(LinksIgreja.youtube),
              trailing: const Icon(Icons.copy),
              onTap: () => copiarTexto(context, 'YouTube', LinksIgreja.youtube),
            ),
          ),
          const SizedBox(height: 10),
          ...cultos.map(
            (c) => Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(
                  Icons.play_lesson,
                  color: IgrejaApp.azulPetroleo,
                ),
                title: Text(
                  c.$2,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(c.$1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TelaPodcast extends StatelessWidget {
  const TelaPodcast({super.key});

  @override
  Widget build(BuildContext context) {
    final episodios = [
      ('Ep. 01 • 28 min', 'Vivendo a Palavra no dia a dia'),
      ('Ep. 02 • 34 min', 'Comunidade, serviço e propósito'),
      ('Ep. 03 • 31 min', 'A importância da EBD na família'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Podcast')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(
                Icons.podcasts,
                color: IgrejaApp.verdeAzulado,
              ),
              title: const Text(
                'Ouvir Podcast no Spotify',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text(LinksIgreja.spotifyPodcast),
              trailing: const Icon(Icons.copy),
              onTap: () => copiarTexto(
                context,
                'Podcast no Spotify',
                LinksIgreja.spotifyPodcast,
              ),
            ),
          ),
          const SizedBox(height: 10),
          ...episodios.map(
            (ep) => Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(
                  Icons.headphones,
                  color: IgrejaApp.verdeAzulado,
                ),
                title: Text(
                  ep.$2,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(ep.$1),
                trailing: const Icon(
                  Icons.play_circle_fill,
                  color: IgrejaApp.azulPetroleo,
                ),
                onTap: () => copiarTexto(
                  context,
                  'Podcast no Spotify',
                  LinksIgreja.spotifyPodcast,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TelaDiretorioMembros extends StatefulWidget {
  const TelaDiretorioMembros({super.key});

  @override
  State<TelaDiretorioMembros> createState() => _TelaDiretorioMembrosState();
}

class _TelaDiretorioMembrosState extends State<TelaDiretorioMembros> {
  String _busca = '';

  static const _membros = [
    (
      'Ana Paula Silva',
      '14/05/1990',
      '(11) 98888-1001',
      'Perdizes • São Paulo',
    ),
    (
      'Carlos Eduardo Lima',
      '02/09/1982',
      '(11) 98888-1002',
      'Butantã • São Paulo',
    ),
    (
      'Mariana Souza',
      '23/11/1995',
      '(11) 98888-1003',
      'Vila Bertioga • São Paulo',
    ),
    ('Rafael Oliveira', '19/03/1987', '(11) 98888-1004', 'Centro • Januária'),
  ];

  @override
  Widget build(BuildContext context) {
    final filtrados = _membros.where((m) {
      final q = _busca.toLowerCase();
      return m.$1.toLowerCase().contains(q) ||
          m.$3.toLowerCase().contains(q) ||
          m.$4.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Diretório de Membros')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Buscar por nome, telefone, bairro ou cidade...',
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _busca = v),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filtrados.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final (nome, nascimento, telefone, local) = filtrados[i];
                return Card(
                  color: Colors.white,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: IgrejaApp.azulPetroleo,
                      foregroundColor: Colors.white,
                      child: Text(nome[0]),
                    ),
                    title: Text(
                      nome,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Nasc.: $nascimento • Tel.: $telefone\n$local',
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class TelaCadastroVisitantes extends StatefulWidget {
  const TelaCadastroVisitantes({super.key});

  @override
  State<TelaCadastroVisitantes> createState() => _TelaCadastroVisitantesState();
}

class _TelaCadastroVisitantesState extends State<TelaCadastroVisitantes> {
  final _nomeCtrl = TextEditingController();
  final _telefoneCtrl = TextEditingController();
  final List<(String, String)> _visitantes = [
    ('Lucas Ferreira', '(11) 99999-0001'),
  ];

  void _salvar() {
    final nome = _nomeCtrl.text.trim();
    final tel = _telefoneCtrl.text.trim();
    if (nome.isEmpty) return;

    setState(() {
      _visitantes.insert(0, (nome, tel.isEmpty ? 'Sem telefone' : tel));
      _nomeCtrl.clear();
      _telefoneCtrl.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Visitante cadastrado com sucesso!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de Visitantes')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _nomeCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Nome completo',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _telefoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Telefone / WhatsApp',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _salvar,
                      child: const Text('Salvar visitante'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Visitantes registrados',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 8),
          ..._visitantes.map(
            (v) => Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(
                  Icons.person,
                  color: IgrejaApp.azulPetroleo,
                ),
                title: Text(
                  v.$1,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(v.$2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TelaAchadosPerdidos extends StatelessWidget {
  const TelaAchadosPerdidos({super.key});

  @override
  Widget build(BuildContext context) {
    final itens = [
      (
        'Bíblia com capa marrom',
        'Encontrado no templo após o culto de domingo',
      ),
      ('Garrafa térmica preta', 'Encontrado na sala da EBD'),
      ('Molho de chaves', 'Na secretaria / recepção'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Achados e Perdidos')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: itens.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final (item, local) = itens[i];
          return Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(
                Icons.inventory_2,
                color: IgrejaApp.verdeAzulado,
              ),
              title: Text(
                item,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(local),
            ),
          );
        },
      ),
    );
  }
}

class TelaMinisterios extends StatelessWidget {
  const TelaMinisterios({super.key});

  static const _ministerios = [
    (
      'Presbitério',
      'Liderança pastoral e orientação da igreja',
      true,
      'Escala da EBD',
    ),
    (
      'Diaconia',
      'Serviço, cuidado prático e acolhimento',
      true,
      'Escala do Domingo',
    ),
    (
      'Louvor',
      'Condução musical e adoração nos encontros',
      true,
      'Escala do Louvor',
    ),
    (
      'Infantil',
      'Ensino bíblico e cuidado com as crianças',
      true,
      'Escala de Aula do Infantil',
    ),
    (
      'Homens da Palavra',
      'Comunhão, estudo e edificação dos homens',
      false,
      '',
    ),
    ('Mulheres', 'Comunhão, oração e edificação das mulheres', false, ''),
    ('Jovens', 'Encontros, discipulado e comunhão dos jovens', false, ''),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ministérios')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ..._ministerios.map((m) {
            final (nome, desc, temEscala, tituloEscala) = m;
            return Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nome,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: IgrejaApp.azulPetroleo,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(desc, style: const TextStyle(color: Colors.black54)),
                    if (temEscala) ...[
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TelaEscalaMinisterio(
                              ministerio: nome,
                              tituloEscala: tituloEscala,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.calendar_month),
                        label: Text(tituloEscala),
                      ),
                    ],
                    if (nome == 'Louvor') ...[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => copiarTexto(
                              context,
                              'Spotify Louvor',
                              LinksIgreja.spotifyArtista,
                            ),
                            icon: const Icon(Icons.album),
                            label: const Text('Spotify'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => copiarTexto(
                              context,
                              'Apple Music Louvor',
                              LinksIgreja.appleMusic,
                            ),
                            icon: const Icon(Icons.music_note),
                            label: const Text('Apple Music'),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class TelaEscalaMinisterio extends StatefulWidget {
  final String ministerio;
  final String tituloEscala;

  const TelaEscalaMinisterio({
    super.key,
    required this.ministerio,
    required this.tituloEscala,
  });

  @override
  State<TelaEscalaMinisterio> createState() => _TelaEscalaMinisterioState();
}

class _TelaEscalaMinisterioState extends State<TelaEscalaMinisterio> {
  final _dataCtrl = TextEditingController();
  final _responsavelCtrl = TextEditingController();
  final _detalheCtrl = TextEditingController();

  late List<(String, String, String)> _itens;

  @override
  void initState() {
    super.initState();
    if (widget.ministerio == 'Presbitério') {
      _itens = [
        (
          'Próximo Domingo (09h)',
          'Presb. Carlos Eduardo',
          'Classe Adultos - EBD',
        ),
      ];
    } else if (widget.ministerio == 'Diaconia') {
      _itens = [
        (
          'Próximo Domingo (10h30)',
          'Ana Paula e Rafael',
          'Recepção e apoio do culto',
        ),
      ];
    } else if (widget.ministerio == 'Louvor') {
      _itens = [
        ('Próximo Domingo (10h30)', 'Equipe Louvor A', 'Ministração e banda'),
      ];
    } else {
      _itens = [
        (
          'Próximo Domingo (09h/10h30)',
          'Prof. Mariana Souza',
          'Aula bíblica infantil',
        ),
      ];
    }
  }

  void _adicionarEscala() {
    if (_dataCtrl.text.trim().isEmpty || _responsavelCtrl.text.trim().isEmpty) {
      return;
    }

    setState(() {
      _itens.insert(0, (
        _dataCtrl.text.trim(),
        _responsavelCtrl.text.trim(),
        _detalheCtrl.text.trim().isEmpty
            ? 'Escala definida pela coordenação'
            : _detalheCtrl.text.trim(),
      ));
      _dataCtrl.clear();
      _responsavelCtrl.clear();
      _detalheCtrl.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Item adicionado em ${widget.tituloEscala}!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.ministerio} • ${widget.tituloEscala}'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Coordenadores: cadastrar / atualizar escala',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: IgrejaApp.azulPetroleo,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _dataCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Data / horário (ex.: Domingo 21/12 • 09h)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _responsavelCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Nome(s) escalado(s)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _detalheCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Turma / função / observação',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _adicionarEscala,
                      child: const Text('Salvar na escala'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            widget.tituloEscala,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          ..._itens.map(
            (item) => Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(
                  Icons.event_available,
                  color: IgrejaApp.verdeAzulado,
                ),
                title: Text(
                  item.$2,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('${item.$1} • ${item.$3}'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TelaInscricoes extends StatefulWidget {
  const TelaInscricoes({super.key});

  @override
  State<TelaInscricoes> createState() => _TelaInscricoesState();
}

class _TelaInscricoesState extends State<TelaInscricoes> {
  final _nomeCtrl = TextEditingController();
  String _tipo = 'Membresia';

  void _enviar() {
    if (_nomeCtrl.text.trim().isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Inscrição de ${_nomeCtrl.text.trim()} ($_tipo) enviada!',
        ),
      ),
    );
    _nomeCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inscrições')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: _tipo,
                  decoration: const InputDecoration(
                    labelText: 'Tipo de inscrição',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Membresia',
                      child: Text('Membresia'),
                    ),
                    DropdownMenuItem(
                      value: 'Presbitério',
                      child: Text('Presbitério'),
                    ),
                    DropdownMenuItem(
                      value: 'Diaconia',
                      child: Text('Diaconia'),
                    ),
                    DropdownMenuItem(value: 'Louvor', child: Text('Louvor')),
                    DropdownMenuItem(
                      value: 'Infantil',
                      child: Text('Infantil'),
                    ),
                    DropdownMenuItem(
                      value: 'Homens da Palavra',
                      child: Text('Homens da Palavra'),
                    ),
                    DropdownMenuItem(
                      value: 'Mulheres',
                      child: Text('Mulheres'),
                    ),
                    DropdownMenuItem(value: 'Jovens', child: Text('Jovens')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _tipo = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _nomeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Seu nome',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _enviar,
                    child: const Text('Enviar inscrição'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TelaIndicacoesLeitura extends StatelessWidget {
  const TelaIndicacoesLeitura({super.key});

  @override
  Widget build(BuildContext context) {
    final livros = [
      ('A Cruz de Cristo', 'John Stott'),
      ('O Conhecimento de Deus', 'J. I. Packer'),
      ('Cristianismo Puro e Simples', 'C. S. Lewis'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Indicações de Leitura')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: livros.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final (titulo, autor) = livros[i];
          return Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(
                Icons.menu_book,
                color: IgrejaApp.azulPetroleo,
              ),
              title: Text(
                titulo,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(autor),
            ),
          );
        },
      ),
    );
  }
}

class TelaFinancas extends StatelessWidget {
  const TelaFinancas({super.key});

  static const double metaOfertas = 10000.0;
  static const double valorArrecadado = 6850.0;
  static const String chavePix = 'contato@ibpalavra.com.br';

  @override
  Widget build(BuildContext context) {
    final progresso = (valorArrecadado / metaOfertas).clamp(0.0, 1.0);
    final percentual = (progresso * 100).toStringAsFixed(0);

    return Scaffold(
      appBar: AppBar(title: const Text('Finanças')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Meta de Ofertas do Mês',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: IgrejaApp.azulPetroleo,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Arrecadado: R\$ ${valorArrecadado.toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Meta: R\$ ${metaOfertas.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: progresso,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(8),
                    color: IgrejaApp.verdeAzulado,
                    backgroundColor: const Color(0x220F3D5E),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$percentual% da meta atingido',
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Contribuições via Pix',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: IgrejaApp.azulPetroleo,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const SelectableText(chavePix),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () =>
                        copiarTexto(context, 'Chave Pix', chavePix),
                    icon: const Icon(Icons.copy),
                    label: const Text('Copiar chave Pix'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SimboloLivroCruzPainter extends CustomPainter {
  final Color cor;

  SimboloLivroCruzPainter({required this.cor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = cor
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.065
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    final livroPath = Path()
      ..moveTo(w * 0.5, h * 0.24)
      ..quadraticBezierTo(w * 0.28, h * 0.14, w * 0.10, h * 0.22)
      ..lineTo(w * 0.10, h * 0.78)
      ..quadraticBezierTo(w * 0.28, h * 0.70, w * 0.5, h * 0.80)
      ..quadraticBezierTo(w * 0.72, h * 0.70, w * 0.90, h * 0.78)
      ..lineTo(w * 0.90, h * 0.22)
      ..quadraticBezierTo(w * 0.72, h * 0.14, w * 0.5, h * 0.24);

    canvas.drawPath(livroPath, paint);

    canvas.drawLine(
      Offset(w * 0.5, h * 0.28),
      Offset(w * 0.5, h * 0.64),
      paint,
    );
    canvas.drawLine(
      Offset(w * 0.36, h * 0.43),
      Offset(w * 0.64, h * 0.43),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant SimboloLivroCruzPainter oldDelegate) {
    return oldDelegate.cor != cor;
  }
}
