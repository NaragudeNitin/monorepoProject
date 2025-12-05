const Map<String, Object> tabListData = {
  'status': 'success',
  'data': [
    {'id': 'inr', 'name': 'INR Wallet'},
    {'id': 'usd', 'name': 'USD Wallet'},
    {'id': 'eur', 'name': 'EUR Wallet'},
  ],
};

const Map<String, Object> tabDetailsData = {
  'status': 'success',
  'data': [
    {
      'id': 'inr',
      'name': 'INR Wallet',
      'currency': 'INR',
      'balance': 125000.75,
      'description': 'Your primary Indian Rupee wallet used for domestic transactions.',
      'icon': 'currency_inr',
      'screens': [
        {'id': 'transactions', 'title': 'Transactions', 'route': '/wallet/inr/transactions'},
        {'id': 'addFunds', 'title': 'Add Funds', 'route': '/wallet/inr/add'},
        {'id': 'withdraw', 'title': 'Withdraw Funds', 'route': '/wallet/inr/withdraw'},
      ],
    },
    {
      'id': 'usd',
      'name': 'USD Wallet',
      'currency': 'USD',
      'balance': 2430.50,
      'description': 'Your USD wallet for handling international payments and settlements.',
      'icon': 'currency_usd',
      'screens': [
        {'id': 'transactions', 'title': 'Transactions', 'route': '/wallet/usd/transactions'},
        {'id': 'addFunds', 'title': 'Add Funds', 'route': '/wallet/usd/add'},
        {'id': 'convert', 'title': 'Convert to INR', 'route': '/wallet/usd/convert'},
      ],
    },
    {
      'id': 'eur',
      'name': 'EUR Wallet',
      'currency': 'EUR',
      'balance': 895.20,
      'description': 'Euro wallet for managing transactions in European markets.',
      'icon': 'currency_eur',
      'screens': [
        {'id': 'transactions', 'title': 'Transactions', 'route': '/wallet/eur/transactions'},
        {'id': 'addFunds', 'title': 'Add Funds', 'route': '/wallet/eur/add'},
        {'id': 'convert', 'title': 'Convert to INR', 'route': '/wallet/eur/convert'},
      ],
    },
  ],
};



