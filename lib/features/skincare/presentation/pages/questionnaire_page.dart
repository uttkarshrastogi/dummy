import 'package:flutter/material.dart';
import '../../data/skincare_service.dart';
import '../../domain/models/skin_type.dart';
import 'results_page.dart';

class QuestionnairePage extends StatefulWidget {
  const QuestionnairePage({Key? key}) : super(key: key);

  @override
  State<QuestionnairePage> createState() => _QuestionnairePageState();
}

class _QuestionnairePageState extends State<QuestionnairePage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final int _totalPages = 6;

  // Answers
  String? _skinFeel;
  String? _poreSize;
  bool? _reactions;
  String? _makeup;
  List<String> _concerns = [];
  int _age = 25;
  String _climateType = 'Moderate';
  bool _hasAllergies = false;
  List<String> _currentProducts = [];

  final SkincareService _skincareService = SkincareService();

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _submitQuestionnaire();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  bool _canProceed() {
    switch (_currentPage) {
      case 0:
        return _skinFeel != null;
      case 1:
        return _poreSize != null;
      case 2:
        return _reactions != null;
      case 3:
        return _makeup != null;
      case 4:
        return _concerns.isNotEmpty;
      case 5:
        return true;
      default:
        return false;
    }
  }

  void _submitQuestionnaire() {
    final answers = {
      'skinFeel': _skinFeel,
      'poreSize': _poreSize,
      'reactions': _reactions,
      'makeup': _makeup,
    };

    final skinType = _skincareService.analyzeSkinType(answers);
    final analysis = SkinAnalysis(
      skinType: skinType,
      concerns: _concerns,
      age: _age,
      climateType: _climateType,
      hasAllergies: _hasAllergies,
      currentProducts: _currentProducts,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultsPage(analysis: analysis),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Skin Analysis'),
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: (_currentPage + 1) / _totalPages,
            backgroundColor: Colors.teal.shade100,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.teal),
          ),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (page) {
                setState(() {
                  _currentPage = page;
                });
              },
              children: [
                _buildQuestion1(),
                _buildQuestion2(),
                _buildQuestion3(),
                _buildQuestion4(),
                _buildQuestion5(),
                _buildQuestion6(),
              ],
            ),
          ),
          _buildNavigationButtons(),
        ],
      ),
    );
  }

  Widget _buildQuestion1() {
    return _buildQuestionCard(
      question: 'How does your skin typically feel throughout the day?',
      child: Column(
        children: [
          _buildRadioOption('Tight and flaky', _skinFeel, (value) {
            setState(() => _skinFeel = value);
          }),
          _buildRadioOption('Shiny and greasy', _skinFeel, (value) {
            setState(() => _skinFeel = value);
          }),
          _buildRadioOption('Comfortable', _skinFeel, (value) {
            setState(() => _skinFeel = value);
          }),
          _buildRadioOption('Oily in T-zone, dry on cheeks', _skinFeel, (value) {
            setState(() => _skinFeel = value);
          }),
          _buildRadioOption('Irritated and red', _skinFeel, (value) {
            setState(() => _skinFeel = value);
          }),
        ],
      ),
    );
  }

  Widget _buildQuestion2() {
    return _buildQuestionCard(
      question: 'What is the size of your pores?',
      child: Column(
        children: [
          _buildRadioOption('Small/barely visible', _poreSize, (value) {
            setState(() => _poreSize = value);
          }),
          _buildRadioOption('Large/visible', _poreSize, (value) {
            setState(() => _poreSize = value);
          }),
          _buildRadioOption('Medium', _poreSize, (value) {
            setState(() => _poreSize = value);
          }),
          _buildRadioOption('Large in T-zone, small elsewhere', _poreSize, (value) {
            setState(() => _poreSize = value);
          }),
        ],
      ),
    );
  }

  Widget _buildQuestion3() {
    return _buildQuestionCard(
      question: 'Does your skin react easily to products or environmental factors?',
      child: Column(
        children: [
          _buildRadioOption('Yes', _reactions == true ? 'Yes' : null, (value) {
            setState(() => _reactions = true);
          }),
          _buildRadioOption('No', _reactions == false ? 'No' : null, (value) {
            setState(() => _reactions = false);
          }),
        ],
      ),
    );
  }

  Widget _buildQuestion4() {
    return _buildQuestionCard(
      question: 'How does makeup or sunscreen sit on your skin?',
      child: Column(
        children: [
          _buildRadioOption('Slides off', _makeup, (value) {
            setState(() => _makeup = value);
          }),
          _buildRadioOption('Cakes or emphasizes dry patches', _makeup, (value) {
            setState(() => _makeup = value);
          }),
          _buildRadioOption('Causes irritation', _makeup, (value) {
            setState(() => _makeup = value);
          }),
          _buildRadioOption('Stays well', _makeup, (value) {
            setState(() => _makeup = value);
          }),
        ],
      ),
    );
  }

  Widget _buildQuestion5() {
    return _buildQuestionCard(
      question: 'What are your main skin concerns? (Select all that apply)',
      child: Column(
        children: [
          _buildCheckboxOption('Acne', _concerns.contains('Acne'), (value) {
            setState(() {
              if (value!) {
                _concerns.add('Acne');
              } else {
                _concerns.remove('Acne');
              }
            });
          }),
          _buildCheckboxOption('Aging', _concerns.contains('Aging'), (value) {
            setState(() {
              if (value!) {
                _concerns.add('Aging');
              } else {
                _concerns.remove('Aging');
              }
            });
          }),
          _buildCheckboxOption('Hyperpigmentation', _concerns.contains('Hyperpigmentation'), (value) {
            setState(() {
              if (value!) {
                _concerns.add('Hyperpigmentation');
              } else {
                _concerns.remove('Hyperpigmentation');
              }
            });
          }),
          _buildCheckboxOption('Redness', _concerns.contains('Redness'), (value) {
            setState(() {
              if (value!) {
                _concerns.add('Redness');
              } else {
                _concerns.remove('Redness');
              }
            });
          }),
          _buildCheckboxOption('Dullness', _concerns.contains('Dullness'), (value) {
            setState(() {
              if (value!) {
                _concerns.add('Dullness');
              } else {
                _concerns.remove('Dullness');
              }
            });
          }),
          _buildCheckboxOption('Texture', _concerns.contains('Texture'), (value) {
            setState(() {
              if (value!) {
                _concerns.add('Texture');
              } else {
                _concerns.remove('Texture');
              }
            });
          }),
        ],
      ),
    );
  }

  Widget _buildQuestion6() {
    return _buildQuestionCard(
      question: 'Tell us a bit more about yourself',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Age',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          Slider(
            value: _age.toDouble(),
            min: 15,
            max: 70,
            divisions: 55,
            label: _age.toString(),
            activeColor: Colors.teal,
            onChanged: (value) {
              setState(() => _age = value.toInt());
            },
          ),
          const SizedBox(height: 20),
          const Text(
            'Climate Type',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: _climateType,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            ),
            items: ['Humid', 'Dry', 'Cold', 'Moderate']
                .map((climate) => DropdownMenuItem(
                      value: climate,
                      child: Text(climate),
                    ))
                .toList(),
            onChanged: (value) {
              setState(() => _climateType = value!);
            },
          ),
          const SizedBox(height: 20),
          CheckboxListTile(
            title: const Text('I have known allergies or very sensitive skin'),
            value: _hasAllergies,
            activeColor: Colors.teal,
            onChanged: (value) {
              setState(() => _hasAllergies = value!);
            },
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard({required String question, required Widget child}) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              question,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 30),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildRadioOption(String text, String? groupValue, Function(String?) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: groupValue == text ? Colors.teal : Colors.grey.shade300,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: RadioListTile<String>(
        title: Text(text),
        value: text,
        groupValue: groupValue,
        activeColor: Colors.teal,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildCheckboxOption(String text, bool value, Function(bool?) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: value ? Colors.teal : Colors.grey.shade300,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: CheckboxListTile(
        title: Text(text),
        value: value,
        activeColor: Colors.teal,
        onChanged: onChanged,
        controlAffinity: ListTileControlAffinity.leading,
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 5,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_currentPage > 0)
            OutlinedButton(
              onPressed: _previousPage,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                side: const BorderSide(color: Colors.teal),
              ),
              child: const Text('Back', style: TextStyle(fontSize: 16)),
            )
          else
            const SizedBox(),
          ElevatedButton(
            onPressed: _canProceed() ? _nextPage : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              disabledBackgroundColor: Colors.grey.shade300,
            ),
            child: Text(
              _currentPage == _totalPages - 1 ? 'Get Results' : 'Next',
              style: const TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
