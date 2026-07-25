import 'package:provider/provider.dart';

import '../repositories/order_repository.dart';
import '../viewmodels/order_detail_viewmodel.dart';
import '../viewmodels/order_list_viewmodel.dart';

final List<ChangeNotifierProvider> appProviders = [
  ChangeNotifierProvider<OrderListViewModel>(
    create: (_) => OrderListViewModel(
      OrderRepository(),
    ),
  ),
  ChangeNotifierProvider<OrderDetailViewModel>(
    create: (_) => OrderDetailViewModel(
      OrderRepository(),
    ),
  ),
];