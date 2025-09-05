import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scrapping_consumer/features/scrapping/presentation/cubit/scrapping_cubit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ScrappingSearchPage extends StatefulWidget {
  const ScrappingSearchPage({super.key});

  @override
  State<ScrappingSearchPage> createState() => _ScrappingSearchPageState();
}

class _ScrappingSearchPageState extends State<ScrappingSearchPage> {
  TextEditingController inputController = TextEditingController();

  Future<void> launch(String url) async {
    final uri = Uri.parse(url);
    final ok = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication, // força abrir no navegador
    );
    if (!ok) throw 'Não foi possível abrir $url';
  }

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10,
              ),
              child: Row(
                children: [
                  Flexible(
                    fit: FlexFit.tight,
                    child: TextField(
                      controller: inputController,
                      decoration: InputDecoration(
                        hintText: 'Search',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 2,
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      minimumSize: Size(90, 55),
                      maximumSize: Size(200, 100),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () {
                      context.read<ScrappingCubit>().fetchScrappingData(
                        inputController.text,
                      );
                    },
                    child: Text(
                      'Send',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            BlocConsumer<ScrappingCubit, ScrappingState>(
              listener: (context, state) {
                if (state is ScrappingError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Error: a pesquisa não foi possível de ser realizada, tente novamente.',
                      ),
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is ScrappingLoaded) {
                  final dataList = state.data;
                  if (dataList.isEmpty) {
                    return Text('Resultado não encontrado.');
                  }

                  return Expanded(
                    child: ListView.builder(
                      itemCount: dataList.length,
                      itemBuilder: (context, index) {
                        final data = dataList[index];
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 20,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(data.title),
                              TextButton(
                                onPressed: () async {
                                  await launch(data.url);
                                },
                                child: Text(data.url),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                }

                if (state is ScrappingLoading) {
                  return CircularProgressIndicator();
                }

                if (state is ScrappingError) {
                  return Text('Error: ${state.message}');
                }
                return SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}
