import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_theme.dart';
import '../../core/routes/app_routes.dart';
import '../../core/constants/app_constants.dart';
import '../../providers/auth_provider.dart';
import '../../providers/booking_provider.dart';
import '../../providers/property_provider.dart';
import '../../models/booking_model.dart';

class BookingRequestScreen extends StatefulWidget {
  final String propertyId;

  const BookingRequestScreen({
    Key? key,
    required this.propertyId,
  }) : super(key: key);

  @override
  State<BookingRequestScreen> createState() => _BookingRequestScreenState();
}

class _BookingRequestScreenState extends State<BookingRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _specialRequestsController = TextEditingController();
  
  DateTime? _startDate;
  DateTime? _endDate;
  int _durationMonths = 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PropertyProvider>(context, listen: false)
          .loadPropertyById(widget.propertyId);
    });
  }

  @override
  void dispose() {
    _specialRequestsController.dispose();
    super.dispose();
  }

  Future<void> _selectStartDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (date != null) {
      setState(() {
        _startDate = date;
        _endDate = date.add(Duration(days: _durationMonths * 30));
      });
    }
  }

  Future<void> _handleBooking() async {
    if (!_formKey.currentState!.validate() || _startDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor completa todos los campos'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final propertyProvider = Provider.of<PropertyProvider>(context, listen: false);
    final bookingProvider = Provider.of<BookingProvider>(context, listen: false);
    
    final property = propertyProvider.selectedProperty;
    if (property == null) return;

    final booking = BookingModel(
      id: '',
      propertyId: widget.propertyId,
      studentId: authProvider.firebaseUser!.uid,
      landlordId: property.landlordId,
      startDate: _startDate!,
      endDate: _endDate!,
      durationMonths: _durationMonths,
      totalAmount: property.price * _durationMonths,
      status: AppConstants.bookingStatusPending,
      specialRequests: _specialRequestsController.text.trim().isNotEmpty
          ? _specialRequestsController.text.trim()
          : null,
      createdAt: DateTime.now(),
    );

    final bookingId = await bookingProvider.createBooking(booking);

    if (!mounted) return;

    if (bookingId != null) {
      Navigator.of(context).pushReplacementNamed(
        AppRoutes.payment,
        arguments: bookingId,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error al crear la reserva'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: '\$', decimalDigits: 0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Solicitar Reserva'),
      ),
      body: Consumer<PropertyProvider>(
        builder: (context, propertyProvider, child) {
          if (propertyProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final property = propertyProvider.selectedProperty;
          if (property == null) {
            return const Center(child: Text('Propiedad no encontrada'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppTheme.spacingM),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Property summary
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppTheme.spacingM),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            property.title,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: AppTheme.spacingS),
                          Text(
                            '${currencyFormat.format(property.price)}/mes',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: AppTheme.spacingL),

                  // Duration
                  Text(
                    'Duración de la renta',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppTheme.spacingM),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '$_durationMonths ${_durationMonths == 1 ? "mes" : "meses"}',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: _durationMonths > 1
                            ? () {
                                setState(() {
                                  _durationMonths--;
                                  if (_startDate != null) {
                                    _endDate = _startDate!.add(Duration(days: _durationMonths * 30));
                                  }
                                });
                              }
                            : null,
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () {
                          setState(() {
                            _durationMonths++;
                            if (_startDate != null) {
                              _endDate = _startDate!.add(Duration(days: _durationMonths * 30));
                            }
                          });
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: AppTheme.spacingL),

                  // Start date
                  Text(
                    'Fecha de inicio',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppTheme.spacingM),
                  OutlinedButton.icon(
                    onPressed: _selectStartDate,
                    icon: const Icon(Icons.calendar_today),
                    label: Text(
                      _startDate != null
                          ? DateFormat('dd/MM/yyyy').format(_startDate!)
                          : 'Seleccionar fecha',
                    ),
                  ),

                  if (_startDate != null && _endDate != null) ...[
                    const SizedBox(height: AppTheme.spacingM),
                    Text(
                      'Fecha de fin: ${DateFormat('dd/MM/yyyy').format(_endDate!)}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],

                  const SizedBox(height: AppTheme.spacingL),

                  // Special requests
                  Text(
                    'Solicitudes especiales (opcional)',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppTheme.spacingM),
                  TextFormField(
                    controller: _specialRequestsController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText: 'Ej: Necesito estacionamiento adicional...',
                    ),
                  ),

                  const SizedBox(height: AppTheme.spacingXL),

                  // Price summary
                  Card(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    child: Padding(
                      padding: const EdgeInsets.all(AppTheme.spacingM),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Renta mensual:'),
                              Text(currencyFormat.format(property.price)),
                            ],
                          ),
                          const SizedBox(height: AppTheme.spacingS),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Duración:'),
                              Text('$_durationMonths ${_durationMonths == 1 ? "mes" : "meses"}'),
                            ],
                          ),
                          const Divider(height: AppTheme.spacingL),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Total:',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Text(
                                currencyFormat.format(property.price * _durationMonths),
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: AppTheme.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: AppTheme.spacingXL),

                  // Submit button
                  Consumer<BookingProvider>(
                    builder: (context, bookingProvider, child) {
                      return SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: bookingProvider.isLoading ? null : _handleBooking,
                          child: bookingProvider.isLoading
                              ? const CircularProgressIndicator(color: Colors.white)
                              : const Text('Continuar al Pago'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
