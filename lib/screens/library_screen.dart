import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../models/library_article_model.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<LibraryArticle> articles = [
      LibraryArticle(
        id: '1',
        title: 'أصحاب الفروض في الشريعة الإسلامية',
        category: 'أحكام أساسية',
        summary: 'تعريف بأصحاب الفروض المقدرة في كتاب الله (النصف، الربع، الثمن، الثلثان، الثلث، السدس).',
        content: 'أصحاب الفروض هم الذين لهم نصيب مقدر شرعاً لا يزول إلا بالتعصيب أو الحجب. وهم اثنا عشر صنفاً: من الرجال أربعة (الأب، الجد للأب، الأخ لأم، الزوج)، ومن النساء ثمانية (الزوجة، البنت، بنت الابن، الأخت الشقيقة، الأخت لأب، الأخت لأم، الأم، الجدة).',
      ),
      LibraryArticle(
        id: '2',
        title: 'قواعد العول والرد في التركات',
        category: 'حالات خاصة',
        summary: 'شرح مبسط لمفهوم العول (زيادة السهم) والرد (نقص السهم) وكيفية التعامل معهما.',
        content: 'العول هو زيادة في سهام الفروض ونقصان في حظوظ الورثة إذا زادت الحصص عن أصل المسألة. والرد هو عكس العول حيث تزيد التركة عن الفروض ولا عاصب، فترد الزيادة على أصحاب الفروض بنسبة حصصهم عدا الزوجين.',
      ),
      LibraryArticle(
        id: '3',
        title: 'المهل القانونية في قضايا التركات والطعون',
        category: 'قانون ومواعيد',
        summary: 'أهم المواعيد الإجرائية للطعن في أحكام قسمة التركات والاعتراض على قوائم المخلف.',
        content: 'تلتزم المحاكم بمواعيد محددة للطعن في الأحكام الصادرة في قضايا المواريث والتركات. وعادة ما تكون مدة الاستئناف ثلاثين يوماً تبدأ من تاريخ صدور الحكم أو إعلانه حسب الأحوال القانونية المرعية.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('المكتبة الشرعية والقانونية'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final article = articles[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                _showArticleDetail(context, article);
              },
              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            article.category,
                            style: const TextStyle(
                              color: AppTheme.primary,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      article.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      article.summary,
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showArticleDetail(BuildContext context, LibraryArticle article) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        expand: false,
        builder: (_, scrollController) => ListView(
          controller: scrollController,
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              article.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              article.category,
              style: const TextStyle(
                  color: AppTheme.secondary, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 24),
            Text(
              article.content,
              style: const TextStyle(
                fontSize: 15,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
