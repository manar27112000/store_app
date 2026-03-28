import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/home_screen/cubit/home_cubit.dart';
import 'package:store_app/features/home_screen/cubit/home_state.dart';
import '../widgets/filter_chip.dart';
import '../widgets/search_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getAllProducts(),
      child: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          final cubit = BlocProvider.of<HomeCubit>(context);
          return Scaffold(
            appBar: AppBar(title: const Text("Products"), elevation: 0),
            body: state is HomeLoadingState
                ? const Center(child: CircularProgressIndicator())
                : state is HomeErrorState
                ? Text(state.message)
                : state is HomeSuccessState
                ? state.products.isEmpty
                      ? Center(child: Text("No products"))
                      : Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SearchBarWidget(),

                              const SizedBox(height: 16),
                              SizedBox(
                                height: 50,
                                child: ListView(
                                  scrollDirection: Axis.horizontal,
                                  children: const [
                                    FilterChipWidget(label: "All"),
                                    FilterChipWidget(label: "Electronics"),
                                    FilterChipWidget(label: "Clothes"),
                                    FilterChipWidget(label: "Shoes"),
                                    FilterChipWidget(label: "Beauty"),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              Expanded(
                                child: GridView.builder(
                                  itemCount: state.products.length,
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        mainAxisSpacing: 20,
                                        crossAxisSpacing: 20,
                                        childAspectRatio: 0.7,
                                      ),
                                  itemBuilder: (context, index) {
                                    return Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.2),
                                            blurRadius: 7,
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              decoration: const BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.vertical(
                                                      top: Radius.circular(5),
                                                    ),
                                                color: Colors.grey,
                                              ),
                                              child: Image.network(
                                                state.products[index].image,

                                                fit: BoxFit.cover,
                                                errorBuilder: (_, _, _) =>
                                                    const Icon(Icons.image),
                                              ),
                                            ),
                                          ),

                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  state.products[index].title,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  state
                                                      .products[index]
                                                      .description,
                                                  style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontSize: 12,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  state.products[index].price
                                                      .toString(),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        )
                : const SizedBox(),
          );
        },
      ),
    );
  }
}
