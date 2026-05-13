# Udhar Manager

A Flutter app for shopkeepers to manage customer credit (udhar) records easily using voice and manual entry in both Hindi and English.

## Features

- **Voice Recognition**: Supports Hindi and English voice input for transactions.
- **Manual Entry**: Form-based input for transactions.
- **Customer Management**: Add, view, and manage customer details.
- **Transaction Tracking**: Record borrowed and paid amounts with automatic balance updates.
- **Dashboard**: Overview of total customers, outstanding udhar, and today's transactions.
- **Offline Database**: Local SQLite database for data persistence.
- **Dark/Light Mode**: Automatic theme switching.
- **Admin Authentication**: Secure login for shopkeepers.

## Installation

1. Ensure Flutter is installed: [Flutter Installation Guide](https://flutter.dev/docs/get-started/install)
2. Clone the repository:
   ```
   git clone https://github.com/MdAimanShafi/udhar-manager.git
   cd udhar-manager
   ```
3. Install dependencies:
   ```
   flutter pub get
   ```
4. Run the app:
   ```
   flutter run
   ```

## Usage

1. **Login**: Use the provided admin credentials.
2. **Dashboard**: View summary statistics.
3. **Add Customers**: From the customer list screen.
4. **Add Transactions**: Use voice input (e.g., "Tabish ne 500 rupees udhar liya") or manual form.
5. **View Details**: Tap on a customer to see their transaction history.

## App Name Suggestions

- UdharBook
- DukanLedger
- CreditMate
- ShopCredit

## Logo Idea

A stylized book with rupee symbols and a shop icon, in blue and green colors for trust and growth.

## Future Enhancements

- Cloud sync with Firebase
- PDF/Excel export for reports
- WhatsApp reminders for pending payments
- AI-powered smart suggestions

## Contributing

Contributions are welcome! Please fork the repository and submit a pull request.

## License

This project is licensed under the MIT License.
