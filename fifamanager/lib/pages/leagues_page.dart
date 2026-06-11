import 'package:flutter/material.dart';
import 'package:fifamanager/routes/app_routes.dart';
import 'package:fifamanager/widgets/app_bottom_navigation.dart';
import 'package:fifamanager/widgets/app_drawer.dart';
import 'package:fifamanager/widgets/standings_table.dart';
import 'package:fifamanager/pages/full_standings_page.dart';

enum LeagueTab { classificacao, artilharia, jogos }

enum LeagueSeries { serieA, serieB, copa }

final _serieBTopStandings = [
  const FullStandingRowData(
    position: '1',
    club: 'VITÓRIA',
    points: '84',
    played: '38',
    victories: '25',
    draws: '9',
    defeats: '4',
    goalsFor: '78',
    goalsAgainst: '60',
    goalDiff: '+18',
    percent: '74%',
    highlight: true,
  ),
  FullStandingRowData(
    position: '2',
    club: 'FORTALEZA',
    points: '78',
    played: '38',
    victories: '23',
    draws: '9',
    defeats: '6',
    goalsFor: '72',
    goalsAgainst: '60',
    goalDiff: '+12',
    percent: '68%',
  ),
  FullStandingRowData(
    position: '3',
    club: 'CRUZEIRO',
    points: '75',
    played: '38',
    victories: '22',
    draws: '9',
    defeats: '7',
    goalsFor: '74',
    goalsAgainst: '64',
    goalDiff: '+10',
    percent: '66%',
  ),
  FullStandingRowData(
    position: '4',
    club: 'CUIABÁ',
    points: '70',
    played: '38',
    victories: '20',
    draws: '10',
    defeats: '8',
    goalsFor: '68',
    goalsAgainst: '62',
    goalDiff: '+6',
    percent: '61%',
  ),
  FullStandingRowData(
    position: '5',
    club: 'AMÉRICA-MG',
    points: '66',
    played: '38',
    victories: '19',
    draws: '9',
    defeats: '10',
    goalsFor: '70',
    goalsAgainst: '68',
    goalDiff: '+2',
    percent: '58%',
  ),
  FullStandingRowData(
    position: '6',
    club: 'CEARÁ',
    points: '62',
    played: '38',
    victories: '18',
    draws: '8',
    defeats: '12',
    goalsFor: '64',
    goalsAgainst: '65',
    goalDiff: '-1',
    percent: '54%',
  ),
];

final _copaTopStandings = [
  FullStandingRowData(
    position: '1',
    club: 'FLUMINENSE',
    points: '58',
    played: '12',
    victories: '18',
    draws: '5',
    defeats: '3',
    goalsFor: '52',
    goalsAgainst: '28',
    goalDiff: '+24',
    percent: '76%',
    highlight: true,
  ),
  FullStandingRowData(
    position: '2',
    club: 'ATLÉTICO-MG',
    points: '55',
    played: '12',
    victories: '17',
    draws: '4',
    defeats: '5',
    goalsFor: '48',
    goalsAgainst: '30',
    goalDiff: '+18',
    percent: '72%',
  ),
  FullStandingRowData(
    position: '3',
    club: 'CORINTHIANS',
    points: '52',
    played: '12',
    victories: '16',
    draws: '4',
    defeats: '6',
    goalsFor: '44',
    goalsAgainst: '28',
    goalDiff: '+16',
    percent: '68%',
  ),
];

final _serieBTopScorers = [
  TopScorerData(
    position: '2',
    name: 'LUCAS SILVA',
    club: 'FORTALEZA',
    goals: '21',
  ),
  TopScorerData(
    position: '3',
    name: 'FELIPE REIS',
    club: 'CRUZEIRO',
    goals: '19',
  ),
];

final _serieBMatches = [
  LeagueMatchData(
    competition: 'SÉRIE B',
    matchDescription: 'VITÓRIA VS FORTALEZA',
    score: '2 - 1',
    result: 'V',
  ),
  LeagueMatchData(
    competition: 'SÉRIE B',
    matchDescription: 'CRUZEIRO VS CUIABÁ',
    score: '1 - 0',
    result: 'V',
  ),
  LeagueMatchData(
    competition: 'SÉRIE B',
    matchDescription: 'AMÉRICA-MG VS CEARÁ',
    score: '2 - 2',
    result: 'E',
  ),
];

final _copaTopScorers = [
  TopScorerData(
    position: '1',
    name: 'GABRIEL MARTINS',
    club: 'FLUMINENSE',
    goals: '8',
  ),
  TopScorerData(
    position: '2',
    name: 'PAULO RICARDO',
    club: 'ATLÉTICO-MG',
    goals: '7',
  ),
  TopScorerData(
    position: '3',
    name: 'LUCAS NUNES',
    club: 'CORINTHIANS',
    goals: '6',
  ),
];

final _copaMatches = [
  LeagueMatchData(
    competition: 'COPA',
    matchDescription: 'FLUMINENSE VS ATLÉTICO-MG',
    score: '2 - 1',
    result: 'V',
  ),
  LeagueMatchData(
    competition: 'COPA',
    matchDescription: 'CORINTHIANS VS SÃO PAULO',
    score: '1 - 1',
    result: 'E',
  ),
  LeagueMatchData(
    competition: 'COPA',
    matchDescription: 'PALMEIRAS VS BOTAFOGO',
    score: '3 - 2',
    result: 'V',
  ),
];

final _leagueTopStandings = [
  FullStandingRowData(
    position: '1',
    club: 'APEX SC',
    points: '94',
    played: '38',
    victories: '28',
    draws: '6',
    defeats: '4',
    goalsFor: '90',
    goalsAgainst: '48',
    goalDiff: '+42',
    percent: '79%',
    highlight: true,
  ),
  FullStandingRowData(
    position: '2',
    club: 'PALMEIRAS',
    points: '78',
    played: '38',
    victories: '24',
    draws: '6',
    defeats: '8',
    goalsFor: '82',
    goalsAgainst: '54',
    goalDiff: '+28',
    percent: '68%',
  ),
  FullStandingRowData(
    position: '3',
    club: 'FLAMENGO',
    points: '75',
    played: '38',
    victories: '23',
    draws: '6',
    defeats: '9',
    goalsFor: '80',
    goalsAgainst: '55',
    goalDiff: '+25',
    percent: '66%',
  ),
  FullStandingRowData(
    position: '4',
    club: 'BOTAFOGO',
    points: '72',
    played: '38',
    victories: '20',
    draws: '12',
    defeats: '6',
    goalsFor: '73',
    goalsAgainst: '55',
    goalDiff: '+18',
    percent: '63%',
  ),
  FullStandingRowData(
    position: '5',
    club: 'ATLÉTICO-MG',
    points: '68',
    played: '38',
    victories: '19',
    draws: '11',
    defeats: '8',
    goalsFor: '70',
    goalsAgainst: '55',
    goalDiff: '+15',
    percent: '61%',
  ),
  FullStandingRowData(
    position: '6',
    club: 'GRÊMIO',
    points: '65',
    played: '38',
    victories: '18',
    draws: '11',
    defeats: '9',
    goalsFor: '68',
    goalsAgainst: '58',
    goalDiff: '+10',
    percent: '57%',
  ),
];

class TopScorerData {
  final String position;
  final String name;
  final String club;
  final String goals;

  const TopScorerData({
    required this.position,
    required this.name,
    required this.club,
    required this.goals,
  });
}

final _topScorers = [
  TopScorerData(
    position: '1',
    name: 'ERLING HAALAND',
    club: 'MAN CITY',
    goals: '28',
  ),
  TopScorerData(
    position: '2',
    name: 'KYLIAN MBAPPÉ',
    club: 'REAL MADRID',
    goals: '24',
  ),
  TopScorerData(
    position: '3',
    name: 'MARCUS ROSSI',
    club: 'APEX SC',
    goals: '21',
  ),
];

class LeagueMatchData {
  final String competition;
  final String matchDescription;
  final String score;
  final String result;

  const LeagueMatchData({
    required this.competition,
    required this.matchDescription,
    required this.score,
    required this.result,
  });
}

final _leagueMatches = [
  LeagueMatchData(
    competition: 'SÉRIE A',
    matchDescription: 'MAN CITY VS ARSENAL',
    score: '2 - 0',
    result: 'V',
  ),
  LeagueMatchData(
    competition: 'SÉRIE A',
    matchDescription: 'LIVERPOOL VS CHELSEA',
    score: '1 - 1',
    result: 'E',
  ),
  LeagueMatchData(
    competition: 'SÉRIE A',
    matchDescription: 'APEX SC VS JUVENTUS',
    score: '3 - 1',
    result: 'V',
  ),
  LeagueMatchData(
    competition: 'SÉRIE A',
    matchDescription: 'REAL MADRID VS BARCELONA',
    score: '0 - 2',
    result: 'D',
  ),
  LeagueMatchData(
    competition: 'SÉRIE A',
    matchDescription: 'BAYERN VS DORTMUND',
    score: '4 - 2',
    result: 'V',
  ),
];

class LeaguesPage extends StatefulWidget {
  const LeaguesPage({super.key});

  @override
  State<LeaguesPage> createState() => _LeaguesPageState();
}

class _LeaguesPageState extends State<LeaguesPage> {
  LeagueTab _activeTab = LeagueTab.classificacao;
  LeagueSeries _activeSeries = LeagueSeries.serieA;

  List<FullStandingRowData> get _selectedStandings {
    switch (_activeSeries) {
      case LeagueSeries.serieA:
        return _leagueTopStandings;
      case LeagueSeries.serieB:
        return _serieBTopStandings;
      case LeagueSeries.copa:
        return _copaTopStandings;
    }
  }

  List<TopScorerData> get _selectedScorers {
    switch (_activeSeries) {
      case LeagueSeries.serieA:
        return _topScorers;
      case LeagueSeries.serieB:
        return _serieBTopScorers;
      case LeagueSeries.copa:
        return _copaTopScorers;
    }
  }

  List<LeagueMatchData> get _selectedMatches {
    switch (_activeSeries) {
      case LeagueSeries.serieA:
        return _leagueMatches;
      case LeagueSeries.serieB:
        return _serieBMatches;
      case LeagueSeries.copa:
        return _copaMatches;
    }
  }

  String get _seriesTitle {
    switch (_activeSeries) {
      case LeagueSeries.serieA:
        return 'SÉRIE A';
      case LeagueSeries.serieB:
        return 'SÉRIE B';
      case LeagueSeries.copa:
        return 'COPA';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101314),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101314),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'FC MANAGER',
          style: TextStyle(
            color: Color(0xFF00FF41),
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
      ),
      drawer: const AppDrawer(activeRoute: AppRoutes.leagues),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SeriesToggle(
                      activeSeries: _activeSeries,
                      onSeriesChanged: (series) => setState(() {
                        _activeSeries = series;
                      }),
                    ),
                    const SizedBox(height: 24),
                    _LeagueTabBar(
                      activeTab: _activeTab,
                      onTabSelected: (tab) {
                        setState(() {
                          _activeTab = tab;
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                    const _RegisterMatchButton(),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            _seriesTitle,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Icon(Icons.emoji_events, color: Color(0xFF00FF41)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildTabContent(),
                  ],
                ),
              ),
            ),
            const AppBottomNavigation(activeRoute: AppRoutes.leagues),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_activeTab) {
      case LeagueTab.classificacao:
        return Column(
          children: [
            FullStandingsTable(standings: _selectedStandings),
            const SizedBox(height: 18),
            _ViewCompleteTableButton(
              standings: _selectedStandings,
              seriesTitle: _seriesTitle,
            ),
          ],
        );
      case LeagueTab.artilharia:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _SectionTitle('ARTILHEIROS'),
            const SizedBox(height: 16),
            ..._selectedScorers.map(
              (scorer) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _TopScorerTile(
                  position: scorer.position,
                  name: scorer.name,
                  club: scorer.club,
                  goals: scorer.goals,
                ),
              ),
            ),
          ],
        );
      case LeagueTab.jogos:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _SectionTitle('JOGOS'),
            const SizedBox(height: 16),
            ..._selectedMatches.map(
              (match) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _RecentMatchTile(
                  competition: match.competition,
                  matchDescription: match.matchDescription,
                  score: match.score,
                  result: match.result,
                ),
              ),
            ),
          ],
        );
    }
  }
}

class _LeagueTabBar extends StatelessWidget {
  final LeagueTab activeTab;
  final ValueChanged<LeagueTab> onTabSelected;

  const _LeagueTabBar({required this.activeTab, required this.onTabSelected});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _LeagueTabButton(
          label: 'CLASSIFICAÇÃO',
          selected: activeTab == LeagueTab.classificacao,
          onTap: () => onTabSelected(LeagueTab.classificacao),
        ),
        const SizedBox(width: 28),
        _LeagueTabButton(
          label: 'ARTILHARIA',
          selected: activeTab == LeagueTab.artilharia,
          onTap: () => onTabSelected(LeagueTab.artilharia),
        ),
        const SizedBox(width: 28),
        _LeagueTabButton(
          label: 'PARTIDAS',
          selected: activeTab == LeagueTab.jogos,
          onTap: () => onTabSelected(LeagueTab.jogos),
        ),
      ],
    );
  }
}

class _LeagueTabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _LeagueTabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: selected
                  ? const Color(0xFF00FF41)
                  : const Color(0xFF7C8579),
              fontWeight: selected ? FontWeight.w900 : FontWeight.w700,
              fontSize: 12,
              letterSpacing: 1.8,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 2,
            width: 80,
            decoration: BoxDecoration(
              color: selected ? const Color(0xFF00FF41) : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}

class _SeriesToggle extends StatelessWidget {
  final LeagueSeries activeSeries;
  final ValueChanged<LeagueSeries> onSeriesChanged;

  const _SeriesToggle({
    required this.activeSeries,
    required this.onSeriesChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF16191D),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF1F2327)),
      ),
      padding: const EdgeInsets.all(6),
      child: Row(
        children: [
          _buildSeriesButton(
            label: 'SÉRIE A',
            selected: activeSeries == LeagueSeries.serieA,
            onTap: () => onSeriesChanged(LeagueSeries.serieA),
          ),
          const SizedBox(width: 8),
          _buildSeriesButton(
            label: 'SÉRIE B',
            selected: activeSeries == LeagueSeries.serieB,
            onTap: () => onSeriesChanged(LeagueSeries.serieB),
          ),
          const SizedBox(width: 8),
          _buildSeriesButton(
            label: 'COPA',
            selected: activeSeries == LeagueSeries.copa,
            onTap: () => onSeriesChanged(LeagueSeries.copa),
          ),
        ],
      ),
    );
  }

  Widget _buildSeriesButton({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF00FF41) : const Color(0xFF131618),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? Colors.black : Colors.white,
              fontWeight: selected ? FontWeight.w900 : FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _RegisterMatchButton extends StatelessWidget {
  const _RegisterMatchButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => Navigator.of(context).pushNamed('/register-match'),
        icon: const Icon(Icons.add, color: Colors.black),
        label: const Text(
          'REGISTRAR PARTIDA',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00FF41),
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class _ViewCompleteTableButton extends StatelessWidget {
  final String seriesTitle;
  final List<FullStandingRowData> standings;

  const _ViewCompleteTableButton({
    required this.seriesTitle,
    required this.standings,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => FullStandingsPage(
                seriesTitle: seriesTitle,
                standings: standings,
              ),
            ),
          );
        },
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          backgroundColor: const Color(0xFF0A1A0E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Text(
          'VER TABELA COMPLETA',
          style: TextStyle(
            color: Color(0xFF00FF41),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _RecentMatchTile extends StatelessWidget {
  final String competition;
  final String matchDescription;
  final String score;
  final String result;

  const _RecentMatchTile({
    required this.competition,
    required this.matchDescription,
    required this.score,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    final resultColor = result == 'V'
        ? const Color(0xFF00FF41)
        : result == 'D'
        ? const Color(0xFFFF6B6B)
        : const Color(0xFF7C8579);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF16191D),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF1F2327)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  competition,
                  style: const TextStyle(
                    color: Color(0xFF00FF41),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  matchDescription,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                score,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A1A0E),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  result,
                  style: TextStyle(
                    color: resultColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TopScorerTile extends StatelessWidget {
  final String position;
  final String name;
  final String club;
  final String goals;

  const _TopScorerTile({
    required this.position,
    required this.name,
    required this.club,
    required this.goals,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF16191D),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF1F2327)),
      ),
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF00FF41)),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0C120C), Color(0xFF101314)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              Text(
                position,
                style: const TextStyle(
                  color: Color(0xFF00FF41),
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  club,
                  style: const TextStyle(
                    color: Color(0xFF7C8579),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Text(
            goals,
            style: const TextStyle(
              color: Color(0xFF00FF41),
              fontSize: 28,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
