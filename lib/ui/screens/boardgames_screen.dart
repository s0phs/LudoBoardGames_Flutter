import 'package:flutter/material.dart';
import 'package:ludoboardgames/model/boardgame.dart';
import 'package:ludoboardgames/model/game_publisher.dart';
import 'package:ludoboardgames/repository/boardgame_repository.dart';
import 'package:ludoboardgames/repository/game_publisher_repository.dart';
import 'package:ludoboardgames/ui/components/boardgame_list_card.dart';
import 'package:ludoboardgames/ui/components/game_publisher_card.dart';
import 'package:ludoboardgames/ui/components/ludo_top_app_bar.dart';

class BoardgamesScreen extends StatefulWidget {
  const BoardgamesScreen({super.key});

  @override
  State<BoardgamesScreen> createState() => _BoardgamesScreenState();
}

class _BoardgamesScreenState extends State<BoardgamesScreen> {
  late List<GamePublisher>
  gamesPublisherState; //realiza a inicialização tardia, não reclama por contrutor

  late List<BoardGame> boardGamesListState;

  @override
  void initState() {
    super.initState();
    gamesPublisherState =
        getAllGamesPublishers(); //ao inicializar o estado já recebe a lista
    boardGamesListState = getAllBoardGames();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: LudoBGTopBar(
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        child: Column(
          children: [
            SizedBox(
              //precisa desse SizedBox para usar o ListView, se não da erro
              height: 96,
              width: double.infinity,
              //separa a vizualização da lista de publishers
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (context, index) {
                  final publisher = gamesPublisherState[index];
                  return GamePublisherCard(
                    gamePublisher: publisher,
                    onClick: (publisher) {
                      setState(() {
                        boardGamesListState = getBoardGamesBy(publisher);
                      });
                    },
                  );
                },
                separatorBuilder: (_, _) => const SizedBox(
                  width: 16,
                ), //espaçamento entre elementos da lista
                itemCount:
                    gamesPublisherState.length, //guarda o tamanho da lista
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: boardGamesListState.isEmpty
                  ? const Center(child: Text('Nenhum jogo encontrado'))
                  : ListView.builder(
                      itemCount: boardGamesListState.length,
                      itemBuilder: (context, index) {
                        final game = boardGamesListState[index];
                        return BoardGameCardList(boardGame: game);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
