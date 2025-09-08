import 'package:bus_ticket_reservation/feature/data/data_source/remote/seat_layout_remote.dart';
import 'package:bus_ticket_reservation/feature/presentation/bloc/seat_layout_bloc.dart';
import 'package:bus_ticket_reservation/feature/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import 'feature/data/repositories/seat_layout_repository_impl.dart';
import 'feature/domain/usecases/fetch_seat_layout.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    final remote = SeatLayoutRemoteDataSource(http.Client());
    final repo = SeatLayoutRepositoryImpl(remote);
    final usecase =
    FetchSeatLayout(repo);


    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bus Seat Layout',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (_) => SeatLayoutBloc(usecase),
        child: const HomePage(),
      ),
    );
  }
}