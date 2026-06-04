import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/joke_viewmodel.dart';

class JokeGridPage extends StatefulWidget {
  const JokeGridPage({super.key});

  @override
  State<JokeGridPage> createState() => _JokeGridPageState();
}

class _JokeGridPageState extends State<JokeGridPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<JokeViewModel>(context, listen: false).loadJokes());
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<JokeViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chuck Norris Jokes"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: _buildBody(vm),
    );
  }

  Widget _buildBody(JokeViewModel vm) {
    if (vm.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (vm.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(vm.errorMessage!),
            ElevatedButton(
              onPressed: () => vm.loadJokes(),
              child: const Text("Reintentar"),
            )
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.8,
      ),
      itemCount: vm.jokes.length,
      itemBuilder: (context, index) {
        final joke = vm.jokes[index];
        return Card(
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.orange[100],
                  radius: 30,
                  child: Image.network(
                    joke.iconUrl,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.face, size: 40),
                  ),
                ),
                const SizedBox(height: 15),
                Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      joke.value,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
