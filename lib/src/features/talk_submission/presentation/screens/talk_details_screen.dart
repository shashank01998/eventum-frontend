import 'package:flutter/material.dart';
// Consider using a state management solution like Riverpod or Bloc for more complex state
// import 'package:flutter_riverpod/flutter_riverpod.dart';

class TalkDetailsScreen extends StatefulWidget {
  const TalkDetailsScreen({super.key});

  @override
  State<TalkDetailsScreen> createState() => _TalkDetailsScreenState();
}

class _TalkDetailsScreenState extends State<TalkDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descriptionController = TextEditingController();
  int _descriptionCharCount = 0;
  final int _maxDescriptionLength = 150;

  // TODO: Add controllers and state for track, format, title, and file upload

  @override
  void initState() {
    super.initState();
    _descriptionController.addListener(() {
      setState(() {
        _descriptionCharCount = _descriptionController.text.length;
      });
    });
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    // TODO: Dispose other controllers
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Process data
      print('Form submitted');
      // TODO: Navigate to the next step (Add Speakers)
    }
  }

  void _goBack() {
    // TODO: Implement back navigation if applicable (e.g., if part of a larger flow)
    Navigator.of(context).pop(); // Example back navigation
  }

  // TODO: Implement file picking logic
  void _pickFile() async {
    print('Pick file');
    // Use file_picker or similar package
    // Example:
    // FilePickerResult? result = await FilePicker.platform.pickFiles();
    // if (result != null) {
    //   PlatformFile file = result.files.first;
    //   print(file.name);
    //   print(file.bytes);
    //   print(file.size);
    //   print(file.extension);
    //   print(file.path);
    //   // TODO: Handle file upload (e.g., to Firebase Storage)
    // } else {
    //   // User canceled the picker
    // }
  }

  @override
  Widget build(BuildContext context) {
    // Basic stepper header representation
    // A more robust implementation might use the Stepper widget
    // or a custom progress indicator widget.
    Widget stepperHeader = Container(
      // TODO: Adjust width/constraints if needed for different screen sizes
      // width: 300,
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildStep(context, number: 1, label: 'Talk details', isActive: true),
          Expanded(
            child: Container(
              height: 1,
              color: Colors.grey.shade300,
              margin: const EdgeInsets.symmetric(horizontal: 8.0),
            ),
          ),
          _buildStep(context,
              number: 2, label: 'Add speakers', isActive: false),
        ],
      ),
    );

    return Scaffold(
      // Consider adding an AppBar if needed
      // appBar: AppBar(title: const Text('Submit Talk')),
      body: SafeArea(
        child: Column(
          children: [
            stepperHeader,
            // Add the success message call here
            _buildSuccessMessage(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            // Update the title here
                            'Final Submission Form',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '*required fields',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: Colors.red),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24.0),
                      // Add asterisk to this label
                      Text(
                        'Talk Details*',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                                fontWeight: FontWeight
                                    .bold), // Or adjust style as needed
                      ),
                      const SizedBox(height: 16.0),
                      _buildTextField(
                          label:
                              'Choose track'), // TODO: Change to Dropdown/Selector
                      const SizedBox(height: 16.0),
                      _buildTextField(
                          label:
                              'Choose format'), // TODO: Change to Dropdown/Selector
                      const SizedBox(height: 16.0),
                      _buildTextField(label: 'Title of the talk'),
                      const SizedBox(height: 16.0),
                      _buildDescriptionField(),
                      const SizedBox(height: 24.0),
                      _buildFileUploadSection(context),
                    ],
                  ),
                ),
              ),
            ),
            _buildNavigationButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(BuildContext context,
      {required int number, required String label, required bool isActive}) {
    final Color activeColor = Theme.of(context).primaryColor;
    final Color inactiveColor = Colors.grey.shade400;
    final Color color = isActive ? activeColor : inactiveColor;

    return Column(
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: color,
          child: Text(
            '$number',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({required String label, bool isRequired = true}) {
    // Assuming all fields shown are required initially based on the image's '*required fields' note
    return TextFormField(
      decoration: InputDecoration(
        labelText: label + (isRequired ? '*' : ''),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        // Consider adding hintText if needed
        // hintText: 'Enter $label',
      ),
      validator: isRequired
          ? (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter ${label.toLowerCase()}';
              }
              return null;
            }
          : null,
      // TODO: Add controller and onChanged if needed
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _descriptionController,
          decoration: InputDecoration(
            labelText: 'Talk description*',
            hintText: 'Tell us more about your talk...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            alignLabelWithHint:
                true, // Keeps label at top when focused/has content
          ),
          maxLines: 5,
          maxLength: _maxDescriptionLength,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter a talk description';
            }
            return null;
          },
          buildCounter: (context,
              {required currentLength, required isFocused, maxLength}) {
            // Custom counter display to match image (bottom-left)
            return Container(
              alignment: Alignment.centerLeft,
              child: Text(
                '$currentLength/$maxLength characters',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildFileUploadSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Submit your final presentation*',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4.0),
        Text(
          'You can edit your presentation deck up to a week before the conference.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 16.0),
        GestureDetector(
          onTap: _pickFile,
          child: Container(
            height: 150, // Adjust height as needed
            decoration: BoxDecoration(
              color: Colors.grey[100], // Light background
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(
                color: Colors.grey.shade300, // Dashed border simulation
                style: BorderStyle
                    .solid, // Actual dashed border is tricky, using solid for now
                width: 1,
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.cloud_upload_outlined,
                      size: 40.0, color: Colors.grey[600]),
                  const SizedBox(height: 8.0),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: Colors.grey[700]),
                        children: [
                          const TextSpan(text: 'Drag and Drop or '),
                          TextSpan(
                            text: 'Choose file',
                            style: TextStyle(
                                color: Theme.of(context).primaryColor,
                                fontWeight: FontWeight.bold),
                            // Add recognizer if needed for specific tap handling
                          ),
                          const TextSpan(text: ' to upload'),
                        ]),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    'Supported Formats: PDF, Slides, PPT, Link or Drive link, no larger than 50MB.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 16.0),
                  ElevatedButton(
                    onPressed:
                        _pickFile, // Reuse picker logic or separate upload logic
                    style: ElevatedButton.styleFrom(
                      // backgroundColor: Colors.grey[200], // Adjust style to match image
                      // foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    child: const Text('Upload'),
                  ),
                ],
              ),
            ),
          ),
        ),
        // TODO: Add display for selected file
      ],
    );
  }

  Widget _buildNavigationButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          OutlinedButton(
            onPressed: _goBack,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(100, 40), // Adjust size as needed
              side: BorderSide(color: Colors.grey.shade400),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            child: const Text('Back'),
          ),
          ElevatedButton(
            onPressed: _submitForm,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(100, 40), // Adjust size as needed
              backgroundColor:
                  Theme.of(context).primaryColor, // Use primary color
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            child: const Text('Next'),
          ),
        ],
      ),
    );
  }

  // New widget method for the success message
  Widget _buildSuccessMessage(BuildContext context) {
    // TODO: Add logic to conditionally display this message based on state (e.g., using a boolean flag in the state)
    bool showSuccessMessage = true; // Example: Replace with actual state logic

    if (!showSuccessMessage) {
      return const SizedBox
          .shrink(); // Return an empty widget if message shouldn't be shown
    }

    return Container(
      margin:
          const EdgeInsets.fromLTRB(24.0, 12.0, 24.0, 0), // Adjusted margins
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: Colors.green[50], // Light green background
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle_outline, color: Colors.green[700]),
          const SizedBox(width: 12.0),
          Expanded(
            child: Text(
              'Congratulations your speaker form has been SUCCESSFULLY selected',
              style: TextStyle(
                  color: Colors.green[800], fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

// TODO: Define how to navigate to this screen, e.g., via GoRouter
// Example GoRouter route (add in your router configuration):
// GoRoute(
//   path: '/submit-talk',
//   builder: (context, state) => const TalkDetailsScreen(),
// ), 