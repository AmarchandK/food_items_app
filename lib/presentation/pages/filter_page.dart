import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/filter/filter_bloc.dart';
import '../blocs/filter/filter_event.dart';
import '../blocs/filter/filter_state.dart';

class FilterPage extends StatelessWidget {
  const FilterPage({super.key});

  Widget _buildSwitchListTile({
    required String title,
    required String description,
    required bool currentValue,
    required Function(bool) updateValue,
  }) {
    return SwitchListTile(
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        description,
        style: const TextStyle(fontSize: 14),
      ),
      value: currentValue,
      onChanged: updateValue,
      activeColor: Colors.orange,
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Filter'),
      ),
      body: BlocBuilder<FilterBloc, FilterState>(
        builder: (context, state) {
          if (state is FilterLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is FilterLoaded) {
            return Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    'Adjust your meal selection',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
                Expanded(
                  child: ListView(
                    children: [
                      _buildSwitchListTile(
                        title: 'Gluten-free',
                        description: 'Only include gluten-free meals',
                        currentValue: state.filter.glutenFree,
                        updateValue: (value) {
                          context.read<FilterBloc>().add(UpdateGlutenFree(value));
                        },
                      ),
                      _buildSwitchListTile(
                        title: 'Lactose-free',
                        description: 'Only include lactose-free meals',
                        currentValue: state.filter.lactoseFree,
                        updateValue: (value) {
                          context
                              .read<FilterBloc>()
                              .add(UpdateLactoseFree(value));
                        },
                      ),
                      _buildSwitchListTile(
                        title: 'Vegetarian',
                        description: 'Only include vegetarian meals',
                        currentValue: state.filter.vegFree,
                        updateValue: (value) {
                          context.read<FilterBloc>().add(UpdateVegFree(value));
                        },
                      ),
                      _buildSwitchListTile(
                        title: 'Vegan',
                        description: 'Only include vegan meals',
                        currentValue: state.filter.veganFree,
                        updateValue: (value) {
                          context.read<FilterBloc>().add(UpdateVeganFree(value));
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          } else if (state is FilterError) {
            return Center(
              child: Text('Error: ${state.message}'),
            );
          }
          return const Center(child: Text('No filters available'));
        },
      ),
    );
  }
}
