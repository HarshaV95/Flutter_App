import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../repository/home_repository.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeBloc(HomeRepository())..add(HomeRequested()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Images')),
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoadInProgress)
              return const Center(child: CircularProgressIndicator());
            if (state is HomeLoadFailure)
              return Center(child: Text(state.error));
            if (state is HomeLoadSuccess) {
              final images = state.images;
              final w = MediaQuery.of(context).size.width;
              return ListView.builder(
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                itemCount: images.length,
                itemBuilder: (context, i) {
                  final img = images[i] as Map<String, dynamic>;
                  final origW = (img['width'] as num).toDouble();
                  final origH = (img['height'] as num).toDouble();
                  final h = w * (origH / origW);
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(
                        img['download_url'],
                        width: w,
                        height: h,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        img['author'] ?? 'Unknown',
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Photo id: ${img['id']}',
                        style: GoogleFonts.montserrat(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 16),
                    ],
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
