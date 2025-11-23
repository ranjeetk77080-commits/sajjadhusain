import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';
import 'package:sizer/sizer.dart';

 

class ArticleDetailScreen extends StatefulWidget {
  const ArticleDetailScreen({Key? key}) : super(key: key);

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  late TabController _tabController;
  bool _isBookmarked = false;
  bool _isDownloading = false;
  double _downloadProgress = 0.0;
  String _selectedText = '';

  // Mock data for the article
  final Map<String, dynamic> _articleData = {
    "id": "case_2024_001",
    "title": "State of Maharashtra vs. Rajesh Kumar & Ors.",
    "caseNumber": "Criminal Appeal No. 1234/2024",
    "date": "12th October 2024",
    "court": "Supreme Court of India",
    "bench": "Division Bench",
    "judges": [
      "Hon'ble Justice Ramesh Chandra",
      "Hon'ble Justice Priya Sharma"
    ],
    "advocates": [
      "Sr. Advocate Vikram Singh (for Appellant)",
      "Advocate Meera Patel (for Respondent)",
      "ASG Arjun Gupta (for State)"
    ],
    "summaries": {
      "tweet":
          "Supreme Court upholds constitutional validity of digital evidence in criminal proceedings, setting precedent for cyber crime cases across India.",
      "tweetConfidence": 0.92,
      "detailed":
          "In a landmark judgment, the Supreme Court of India has ruled that digital evidence, including electronic records, emails, and digital communications, holds the same evidentiary value as physical evidence in criminal proceedings. The court emphasized that with proper authentication and chain of custody, digital evidence can be relied upon for conviction. This decision addresses the growing need for legal framework adaptation to technological advancement in the justice system. The judgment provides clear guidelines for collection, preservation, and presentation of digital evidence, ensuring both prosecution and defense rights are protected while maintaining the integrity of the judicial process.",
      "detailedConfidence": 0.89,
      "full":
          "The Supreme Court of India, in this comprehensive judgment delivered by a Division Bench comprising Hon'ble Justice Ramesh Chandra and Hon'ble Justice Priya Sharma, has addressed the critical question of admissibility and reliability of digital evidence in criminal proceedings. The case arose from a challenge to the conviction based primarily on digital evidence including WhatsApp messages, email communications, and server logs. The court has laid down detailed guidelines for the authentication of digital evidence, emphasizing the importance of maintaining proper chain of custody from the point of seizure to presentation in court. The judgment clarifies that Section 65B of the Indian Evidence Act, 1872, provides adequate framework for admitting electronic evidence, but requires strict compliance with procedural safeguards. The court has also addressed concerns regarding the possibility of tampering with digital evidence and has mandated the use of hash values and digital signatures for ensuring integrity. This landmark decision is expected to significantly impact the prosecution of cyber crimes, financial frauds, and other offenses where digital evidence plays a crucial role. The judgment also provides protection against misuse by requiring corroborative evidence and establishing clear standards for expert testimony regarding digital forensics.",
      "fullConfidence": 0.87
    },
    "fullJudgmentText": """IN THE SUPREME COURT OF INDIA
CRIMINAL APPELLATE JURISDICTION
CRIMINAL APPEAL NO. 1234 OF 2024

STATE OF MAHARASHTRA                    ...APPELLANT
VERSUS
RAJESH KUMAR & ORS.                     ...RESPONDENTS

BEFORE:
HON'BLE MR. JUSTICE RAMESH CHANDRA
HON'BLE MS. JUSTICE PRIYA SHARMA

For Appellant: Sr. Advocate Vikram Singh
For Respondent: Advocate Meera Patel
For State: ASG Arjun Gupta

JUDGMENT

Justice Ramesh Chandra (for the Bench):

1. This appeal arises from the judgment dated 15th March 2024 passed by the High Court of Bombay in Criminal Appeal No. 567/2023, whereby the High Court set aside the conviction of the respondents under Sections 420, 468, and 471 of the Indian Penal Code, 1860.

2. The primary question that falls for consideration in this appeal is the admissibility and evidentiary value of digital evidence in criminal proceedings, particularly in cases involving cyber crimes and financial frauds.

FACTUAL BACKGROUND:

3. The respondents were charged with cheating and forgery in connection with a fraudulent scheme involving fake investment opportunities promoted through social media platforms and messaging applications.

4. The prosecution's case was primarily based on digital evidence including:
   a) WhatsApp chat conversations between the accused and victims
   b) Email communications containing fraudulent investment proposals
   c) Server logs from the accused's website
   d) Digital payment records and transaction histories
   e) Social media posts and advertisements

5. The Trial Court, relying heavily on the digital evidence, convicted all the respondents and sentenced them to rigorous imprisonment for three years along with a fine of ₹50,000 each.

6. The High Court, in appeal, held that the digital evidence was not properly authenticated under Section 65B of the Indian Evidence Act, 1872, and therefore could not be relied upon for sustaining the conviction.

CONTENTIONS:

7. The learned Senior Advocate for the appellant State contended that:
   a) Digital evidence, when properly collected and authenticated, has the same evidentiary value as physical evidence
   b) The requirements of Section 65B were substantially complied with
   c) The High Court erred in completely discarding the digital evidence

8. The learned counsel for the respondents argued that:
   a) Digital evidence is inherently unreliable due to possibilities of tampering
   b) Strict compliance with Section 65B is mandatory
   c) The prosecution failed to establish proper chain of custody

LEGAL FRAMEWORK:

9. Section 65B of the Indian Evidence Act, 1872, provides the framework for admissibility of electronic evidence. The section requires that electronic evidence be accompanied by a certificate identifying the electronic record and describing the manner in which it was produced.

10. In Anvar P.V. v. P.K. Basheer (2014) 10 SCC 473, this Court held that electronic evidence without compliance with Section 65B is inadmissible.

ANALYSIS AND FINDINGS:

11. The digital age has transformed the nature of evidence in legal proceedings. Courts must adapt to technological advancement while maintaining the fundamental principles of evidence law.

12. We find that digital evidence, when properly authenticated and presented in accordance with established legal procedures, carries the same weight as traditional physical evidence.

13. The key requirements for admissibility of digital evidence are:
    a) Proper authentication under Section 65B
    b) Maintenance of chain of custody
    c) Demonstration of integrity through technical means such as hash values
    d) Expert testimony regarding the reliability of the digital forensic process

14. In the present case, we find that the prosecution has substantially complied with the requirements of Section 65B. The certificate produced clearly identifies the electronic records and describes the manner of their production.

15. The argument that digital evidence is inherently unreliable is not sustainable in the modern context. With proper safeguards and technical verification, digital evidence can be as reliable as, if not more reliable than, traditional evidence.

GUIDELINES FOR DIGITAL EVIDENCE:

16. To ensure uniformity in the treatment of digital evidence across all courts, we lay down the following guidelines:

    a) Authentication: All digital evidence must be accompanied by a certificate under Section 65B, clearly identifying the source and method of production.

    b) Chain of Custody: A clear chain of custody must be maintained from the point of seizure to presentation in court, with proper documentation at each stage.

    c) Integrity Verification: Hash values or digital signatures should be used to verify the integrity of digital evidence and detect any tampering.

    d) Expert Testimony: Where technical aspects are involved, expert testimony should be provided to explain the reliability and authenticity of the digital evidence.

    e) Corroboration: While digital evidence can be the primary basis for conviction, it is advisable to seek corroborative evidence where possible.

    f) Storage and Preservation: Digital evidence should be stored in a secure manner to prevent unauthorized access or modification.

CONCLUSION:

17. In light of the above analysis, we find that the High Court erred in completely discarding the digital evidence. The evidence was properly authenticated and the chain of custody was maintained.

18. The conviction of the respondents is hereby restored. However, considering the time already spent in custody and the nature of the offense, we reduce the sentence to the period already undergone along with the fine imposed by the Trial Court.

19. This judgment shall serve as a precedent for the treatment of digital evidence in criminal proceedings and shall be followed by all courts across the country.

20. The appeal is allowed in the above terms.

                                        (RAMESH CHANDRA)
                                        JUDGE

                                        (PRIYA SHARMA)
                                        JUDGE

New Delhi,
October 12, 2024"""
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  void _handleBookmarkToggle() {
    setState(() {
      _isBookmarked = !_isBookmarked;
    });

    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isBookmarked ? 'Added to bookmarks' : 'Removed from bookmarks',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleHighlight() {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Highlight tool activated. Select text to highlight.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _handleAnnotate() {
    _showAnnotationDialog();
  }

  void _showAnnotationDialog() {
    final TextEditingController noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Add Annotation',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_selectedText.isNotEmpty) ...[
              Text(
                'Selected Text:',
                style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 1.h),
              Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.primaryContainer
                      .withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _selectedText.length > 100
                      ? '${_selectedText.substring(0, 100)}...'
                      : _selectedText,
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              SizedBox(height: 2.h),
            ],
            TextField(
              controller: noteController,
              decoration: const InputDecoration(
                hintText: 'Enter your note here...',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (noteController.text.trim().isNotEmpty) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Annotation saved successfully'),
                    duration: Duration(seconds: 2),
                  ),
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _handleShare() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Share Judgment',
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 3.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildShareOption(
                  icon: Icons.link,
                  label: 'Copy Link',
                  onTap: () {
                    Clipboard.setData(const ClipboardData(
                      text: 'https://legaltech.pro/case/2024_001',
                    ));
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Link copied to clipboard')),
                    );
                  },
                ),
                _buildShareOption(
                  icon: Icons.email,
                  label: 'Email',
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Opening email app...')),
                    );
                  },
                ),
                _buildShareOption(
                  icon: Icons.message,
                  label: 'Message',
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Opening messaging app...')),
                    );
                  },
                ),
              ],
            ),
            SizedBox(height: 3.h),
          ],
        ),
      ),
    );
  }

  Widget _buildShareOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: CustomIconWidget(
                iconName: icon.codePoint.toString(),
                color: AppTheme.primary,
                size: 24,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              label,
              style: AppTheme.lightTheme.textTheme.labelMedium,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleDownload() async {
    setState(() {
      _isDownloading = true;
      _downloadProgress = 0.0;
    });

    // Simulate download progress
    for (int i = 0; i <= 100; i += 10) {
      await Future.delayed(const Duration(milliseconds: 200));
      if (mounted) {
        setState(() {
          _downloadProgress = i / 100;
        });
      }
    }

    setState(() {
      _isDownloading = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Judgment downloaded successfully'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _handleTextSelection(String selectedText) {
    setState(() {
      _selectedText = selectedText;
    });
    HapticFeedback.selectionClick();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.lightTheme.colorScheme.onPrimary,
            size: 24,
          ),
        ),
        title: Text(
          'Case Details',
          style: AppTheme.lightTheme.appBarTheme.titleTextStyle,
        ),
        actions: [
          if (_isDownloading)
            Container(
              margin: EdgeInsets.symmetric(horizontal: 2.w),
              child: CircularProgressIndicator(
                value: _downloadProgress,
                backgroundColor: AppTheme.lightTheme.colorScheme.onPrimary
                    .withValues(alpha: 0.3),
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppTheme.lightTheme.colorScheme.onPrimary,
                ),
              ),
            )
          else
            IconButton(
              onPressed: _handleDownload,
              icon: CustomIconWidget(
                iconName: 'download',
                color: AppTheme.lightTheme.colorScheme.onPrimary,
                size: 24,
              ),
            ),
          IconButton(
            onPressed: _handleShare,
            icon: CustomIconWidget(
              iconName: 'share',
              color: AppTheme.lightTheme.colorScheme.onPrimary,
              size: 24,
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Summary'),
            Tab(text: 'Full Text'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Case header (always visible)
          CaseHeaderWidget(caseData: _articleData),

          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Summary tab
                SingleChildScrollView(
                  controller: _scrollController,
                  child: AiSummaryWidget(summaryData: _articleData),
                ),

                // Full text tab
                JudgmentTextWidget(
                  judgmentText: _articleData['fullJudgmentText'] as String,
                  onTextSelected: _handleTextSelection,
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomToolbarWidget(
        isBookmarked: _isBookmarked,
        onBookmarkToggle: _handleBookmarkToggle,
        onHighlight: _handleHighlight,
        onAnnotate: _handleAnnotate,
        onShare: _handleShare,
      ),
      floatingActionButton: FloatingActionMenuWidget(
        onBookmark: _handleBookmarkToggle,
        onHighlight: _handleHighlight,
        onAnnotate: _handleAnnotate,
        onDownload: _handleDownload,
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _tabController.dispose();
    super.dispose();
  }
  
  JudgmentTextWidget({required String judgmentText, required void Function(String selectedText) onTextSelected}) {}
  
  Widget? FloatingActionMenuWidget({required void Function() onBookmark, required void Function() onHighlight, required void Function() onAnnotate, required Future<void> Function() onDownload}) {}
  
  Widget? BottomToolbarWidget({required bool isBookmarked, required void Function() onBookmarkToggle, required void Function() onHighlight, required void Function() onAnnotate, required void Function() onShare}) {}
  
  Widget? AiSummaryWidget({required Map<String, dynamic> summaryData}) {}
  
  CaseHeaderWidget({required Map<String, dynamic> caseData}) {}
}
