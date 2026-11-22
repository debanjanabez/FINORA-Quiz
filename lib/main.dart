import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const FinoraApp());
}

// FINORA COLOUR PALETTE — Palette B
const Color lavender = Color(0xFFF7F3FF);
const Color purple = Color(0xFF6546C8);
const Color lightPurple = Color(0xFFB69AF5);
const Color gold = Color(0xFFFFD477);
const Color darkText = Color(0xFF29213D);
const Color palePurple = Color(0xFFEDE6FF);

// QUESTION MODEL
class QuizQuestion {
  final String question;
  final List<String> options;
  final int answer;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.answer,
    required this.explanation,
  });
}

// QUESTION BANK — 15 questions per category, ordered Easy → Medium → Hard
final Map<String, List<QuizQuestion>> quizData = {
  "Budgeting": [
    QuizQuestion(
      question: "What is a budget?",
      options: ["A shopping list", "A plan for income and expenses", "A type of loan", "A bank account"],
      answer: 1,
      explanation: "A budget plans how money will be earned, spent and saved.",
    ),
    QuizQuestion(
      question: "What does income mean?",
      options: ["Money earned or received", "Money borrowed", "Money spent", "Money lost"],
      answer: 0,
      explanation: "Income is money you receive, such as salary or allowance.",
    ),
    QuizQuestion(
      question: "Which is usually a fixed expense?",
      options: ["Movie tickets", "Monthly rent", "Snacks", "Shopping"],
      answer: 1,
      explanation: "Rent is generally a regular fixed expense.",
    ),
    QuizQuestion(
      question: "What is a need?",
      options: ["A new gaming console", "A designer bag", "Basic food", "A concert ticket"],
      answer: 2,
      explanation: "Needs are essentials such as food, housing and basic transport.",
    ),
    QuizQuestion(
      question: "What is a good first step when making a budget?",
      options: ["Track income and expenses", "Buy something immediately", "Ignore small expenses", "Borrow money"],
      answer: 0,
      explanation: "Knowing what comes in and goes out helps you plan.",
    ),
    QuizQuestion(
      question: "You receive ₹5,000 and spend ₹3,800. How much remains?",
      options: ["₹800", "₹1,000", "₹1,200", "₹1,800"],
      answer: 2,
      explanation: "₹5,000 minus ₹3,800 leaves ₹1,200.",
    ),
    QuizQuestion(
      question: "Which expense is variable?",
      options: ["Monthly rent", "Fixed subscription", "Electricity bill", "Loan instalment with fixed EMI"],
      answer: 2,
      explanation: "A variable expense can change from month to month.",
    ),
    QuizQuestion(
      question: "What does the 50/30/20 rule suggest?",
      options: ["Spend all income", "Divide needs, wants and savings", "Save only when rich", "Borrow 20%"],
      answer: 1,
      explanation: "It is a guideline: 50% needs, 30% wants and 20% savings.",
    ),
    QuizQuestion(
      question: "Why track small purchases?",
      options: ["They never matter", "They can add up over time", "They increase income", "They reduce taxes automatically"],
      answer: 1,
      explanation: "Small frequent expenses can become a large total.",
    ),
    QuizQuestion(
      question: "Your expenses exceed your income. What should you do first?",
      options: ["Take another loan", "Review and reduce non-essential spending", "Stop tracking", "Use all savings for shopping"],
      answer: 1,
      explanation: "Reviewing spending helps bring the budget back within income.",
    ),
    QuizQuestion(
      question: "You earn ₹12,000. Using a 20% savings target, how much should you save?",
      options: ["₹1,200", "₹2,000", "₹2,400", "₹3,000"],
      answer: 2,
      explanation: "20% of ₹12,000 is ₹2,400.",
    ),
    QuizQuestion(
      question: "A yearly subscription costs ₹1,200. What is its monthly equivalent?",
      options: ["₹50", "₹100", "₹120", "₹200"],
      answer: 1,
      explanation: "₹1,200 divided by 12 months is ₹100.",
    ),
    QuizQuestion(
      question: "Your income falls unexpectedly. Which budget change is most sensible?",
      options: ["Increase wants spending", "Prioritise essentials and pause optional costs", "Ignore the change", "Use credit for every purchase"],
      answer: 1,
      explanation: "Adjusting flexible spending protects essential payments.",
    ),
    QuizQuestion(
      question: "You have ₹2,000 left after essentials. A goal needs ₹1,500 and fun costs ₹1,000. What is the shortfall if you do both?",
      options: ["₹0", "₹250", "₹500", "₹1,000"],
      answer: 2,
      explanation: "Together they cost ₹2,500, which is ₹500 above the amount available.",
    ),
    QuizQuestion(
      question: "Why review a budget regularly?",
      options: ["Income and expenses can change", "Budgets never change", "To avoid saving", "To increase fees"],
      answer: 0,
      explanation: "Regular reviews keep a budget realistic and useful.",
    ),
  ],
  "Saving": [
    QuizQuestion(
      question: "Why should you save money?",
      options: ["To avoid planning", "To prepare for future needs", "To spend everything later", "To increase expenses"],
      answer: 1,
      explanation: "Savings help prepare for emergencies and future goals.",
    ),
    QuizQuestion(
      question: "What is an emergency fund?",
      options: ["Money for shopping", "Money for vacations", "Money kept for unexpected expenses", "Money spent every day"],
      answer: 2,
      explanation: "An emergency fund supports you during unexpected situations.",
    ),
    QuizQuestion(
      question: "Which habit helps build savings?",
      options: ["Saving regularly", "Ignoring expenses", "Borrowing frequently", "Spending impulsively"],
      answer: 0,
      explanation: "Consistent saving helps build money over time.",
    ),
    QuizQuestion(
      question: "Where is money generally safer for short-term goals?",
      options: ["A regulated bank savings account", "A random online link", "An unverified scheme", "A friend's wallet"],
      answer: 0,
      explanation: "A bank savings account is designed to hold deposits securely.",
    ),
    QuizQuestion(
      question: "What does 'pay yourself first' mean?",
      options: ["Save a portion before discretionary spending", "Spend before earning", "Never pay bills", "Borrow to save"],
      answer: 0,
      explanation: "Set aside savings when income arrives, before optional spending.",
    ),
    QuizQuestion(
      question: "You save ₹300 every week for 4 weeks. How much do you save?",
      options: ["₹900", "₹1,000", "₹1,200", "₹1,500"],
      answer: 2,
      explanation: "₹300 multiplied by 4 is ₹1,200.",
    ),
    QuizQuestion(
      question: "Which is a short-term savings goal?",
      options: ["Retirement in 35 years", "Buying a laptop in 6 months", "A house in 20 years", "College fund for a newborn"],
      answer: 1,
      explanation: "A purchase planned within six months is a short-term goal.",
    ),
    QuizQuestion(
      question: "Why keep emergency savings accessible?",
      options: ["Emergencies need quick funds", "It guarantees high returns", "It removes all risk", "It avoids budgeting"],
      answer: 0,
      explanation: "Emergency funds should be available when unexpected costs arise.",
    ),
    QuizQuestion(
      question: "What is compound interest?",
      options: ["Interest only on the original amount", "Interest on principal and accumulated interest", "A bank penalty", "A monthly tax"],
      answer: 1,
      explanation: "Compound interest earns interest on previously earned interest too.",
    ),
    QuizQuestion(
      question: "Which approach can make saving easier?",
      options: ["Set an automatic transfer", "Wait for leftover money every time", "Avoid a goal", "Spend first"],
      answer: 0,
      explanation: "Automatic transfers help make saving consistent.",
    ),
    QuizQuestion(
      question: "You need ₹6,000 in 5 months. How much should you save monthly?",
      options: ["₹600", "₹1,000", "₹1,200", "₹1,500"],
      answer: 2,
      explanation: "₹6,000 divided by 5 is ₹1,200 per month.",
    ),
    QuizQuestion(
      question: "Why might inflation affect savings?",
      options: ["It can reduce purchasing power", "It guarantees higher returns", "It stops prices changing", "It removes bank risk"],
      answer: 0,
      explanation: "When prices rise, the same amount of money buys less.",
    ),
    QuizQuestion(
      question: "An account pays 5% simple annual interest on ₹10,000. Interest after one year is:",
      options: ["₹50", "₹500", "₹1,000", "₹5,000"],
      answer: 1,
      explanation: "5% of ₹10,000 is ₹500.",
    ),
    QuizQuestion(
      question: "You have an emergency fund and a long-term goal. Which is sensible?",
      options: ["Use emergency money for every sale", "Keep emergency savings separate from goal savings", "Invest all emergency money in one risky asset", "Stop tracking both"],
      answer: 1,
      explanation: "Separate funds help protect emergency money from planned spending.",
    ),
    QuizQuestion(
      question: "A savings plan is falling behind. What should you review?",
      options: ["Goal timeline and regular contribution", "Only the bank logo", "Your friend's spending", "Nothing"],
      answer: 0,
      explanation: "Adjusting the contribution or timeline can make the plan achievable.",
    ),
  ],
  "Banking & Interest": [
    QuizQuestion(
      question: "What is interest?",
      options: ["A bank fee only", "The cost of borrowing or reward for saving", "A type of tax", "A shopping discount"],
      answer: 1,
      explanation: "Interest is paid on savings or charged on borrowed money.",
    ),
    QuizQuestion(
      question: "What is a savings account?",
      options: ["An account used to store money", "A loan agreement", "A stock exchange", "A credit card"],
      answer: 0,
      explanation: "A savings account lets you deposit and withdraw money and may earn interest.",
    ),
    QuizQuestion(
      question: "What does ATM stand for?",
      options: ["Automatic Transfer Method", "Any Time Money", "Automated Teller Machine", "Account Transfer Mode"],
      answer: 2,
      explanation: "ATM stands for Automated Teller Machine.",
    ),
    QuizQuestion(
      question: "What is a bank statement?",
      options: ["A record of account transactions", "A loan application", "A debit card PIN", "A stock price list"],
      answer: 0,
      explanation: "A bank statement summarises money entering and leaving an account.",
    ),
    QuizQuestion(
      question: "What is a debit card generally linked to?",
      options: ["Your bank account", "A company's shares", "A personal loan only", "A tax return"],
      answer: 0,
      explanation: "Debit card purchases usually draw from the linked bank account.",
    ),
    QuizQuestion(
      question: "What is the principal in a deposit?",
      options: ["The original amount deposited", "The interest earned only", "A penalty", "The bank branch"],
      answer: 0,
      explanation: "Principal is the starting amount on which interest may be calculated.",
    ),
    QuizQuestion(
      question: "If you deposit ₹2,000 and earn ₹100 interest, what is the balance?",
      options: ["₹2,000", "₹2,050", "₹2,100", "₹2,200"],
      answer: 2,
      explanation: "₹2,000 plus ₹100 equals ₹2,100.",
    ),
    QuizQuestion(
      question: "Which interest rate is usually better for a borrower, all else equal?",
      options: ["Lower rate", "Higher rate", "Rate does not matter", "Any rate above 50%"],
      answer: 0,
      explanation: "A lower borrowing rate generally means less interest cost.",
    ),
    QuizQuestion(
      question: "What is a minimum balance requirement?",
      options: ["A minimum amount an account may need to maintain", "The maximum ATM withdrawal", "A PIN length", "A loan duration"],
      answer: 0,
      explanation: "Some accounts require a specified minimum balance.",
    ),
    QuizQuestion(
      question: "What is a UPI transaction linked to?",
      options: ["A bank account", "A paper cheque only", "A stock exchange", "A passport"],
      answer: 0,
      explanation: "UPI enables bank-account-to-bank-account digital payments.",
    ),
    QuizQuestion(
      question: "A bank advertises 6% annual simple interest on ₹20,000. What is one year's interest?",
      options: ["₹600", "₹1,000", "₹1,200", "₹2,000"],
      answer: 2,
      explanation: "6% of ₹20,000 is ₹1,200.",
    ),
    QuizQuestion(
      question: "Why compare annual percentage rates and fees before borrowing?",
      options: ["To understand the total borrowing cost", "To choose the prettiest card", "To avoid reading terms", "To guarantee approval"],
      answer: 0,
      explanation: "Rates and fees together help reveal the actual cost.",
    ),
    QuizQuestion(
      question: "What is the effect of compounding more frequently, with the same nominal rate?",
      options: ["It can increase the effective return", "It always removes interest", "It halves principal", "It makes the rate zero"],
      answer: 0,
      explanation: "More frequent compounding can produce a higher effective return.",
    ),
    QuizQuestion(
      question: "What should you do if a bank statement shows an unfamiliar transaction?",
      options: ["Report it promptly to the bank", "Ignore it", "Share your PIN online", "Delete the statement"],
      answer: 0,
      explanation: "Prompt reporting helps the bank investigate unauthorised activity.",
    ),
    QuizQuestion(
      question: "A loan has a floating interest rate. What does that mean?",
      options: ["The rate can change over time", "The rate is always zero", "The principal disappears", "The loan is a gift"],
      answer: 0,
      explanation: "Floating rates may move when the benchmark or lender rate changes.",
    ),
  ],
  "Digital Safety": [
    QuizQuestion(
      question: "Should you share your UPI PIN?",
      options: ["With friends", "With callers claiming to be bank staff", "Never share it", "On social media"],
      answer: 2,
      explanation: "Never share your UPI PIN, OTP or banking passwords.",
    ),
    QuizQuestion(
      question: "What should you do with a suspicious payment link?",
      options: ["Click immediately", "Forward it", "Enter your bank details", "Avoid clicking and verify the source"],
      answer: 3,
      explanation: "Suspicious links may be phishing attempts.",
    ),
    QuizQuestion(
      question: "When do you enter your UPI PIN?",
      options: ["To receive every payment", "To authorise a payment", "To check a message", "To receive an OTP"],
      answer: 1,
      explanation: "A UPI PIN authorises payments; it is not needed to receive money.",
    ),
    QuizQuestion(
      question: "What is an OTP?",
      options: ["One-Time Password", "Online Transfer Price", "Open Transaction Profile", "Official Tax Payment"],
      answer: 0,
      explanation: "An OTP is a temporary code used to verify an action.",
    ),
    QuizQuestion(
      question: "What makes a password stronger?",
      options: ["Using your name only", "A long unique mix of characters", "Using 123456", "Sharing it with friends"],
      answer: 1,
      explanation: "Long, unique passwords are harder to guess.",
    ),
    QuizQuestion(
      question: "A caller asks for your OTP to reverse a payment. What should you do?",
      options: ["Share it quickly", "Refuse and contact your bank through official channels", "Post it publicly", "Install their app"],
      answer: 1,
      explanation: "Banks do not need you to disclose an OTP to callers.",
    ),
    QuizQuestion(
      question: "What is phishing?",
      options: ["A method to steal information using fake messages or sites", "A type of savings account", "A safe payment method", "A budgeting rule"],
      answer: 0,
      explanation: "Phishing tricks people into revealing sensitive information.",
    ),
    QuizQuestion(
      question: "Why enable two-factor authentication?",
      options: ["It adds another layer of account security", "It removes passwords", "It guarantees no scams", "It shares your details"],
      answer: 0,
      explanation: "A second verification step makes account access harder for attackers.",
    ),
    QuizQuestion(
      question: "You receive a collect request you did not expect. What is safest?",
      options: ["Approve it", "Decline and verify with the sender", "Enter your PIN", "Forward to everyone"],
      answer: 1,
      explanation: "Do not approve unknown payment requests.",
    ),
    QuizQuestion(
      question: "What should you check before entering bank details on a website?",
      options: ["The genuine website address and secure connection", "The number of pop-ups", "The colour of the page only", "The number of advertisements"],
      answer: 0,
      explanation: "Check the domain carefully and use trusted official sites.",
    ),
    QuizQuestion(
      question: "A stranger offers a reward if you scan a QR code and enter your PIN. This is:",
      options: ["A guaranteed reward", "A warning sign of a scam", "A bank requirement", "A savings scheme"],
      answer: 1,
      explanation: "Unexpected rewards and PIN requests are common scam warning signs.",
    ),
    QuizQuestion(
      question: "What is the safest way to use public Wi-Fi for banking?",
      options: ["Avoid sensitive transactions on untrusted networks", "Share passwords with the network owner", "Disable all security", "Use any link sent by strangers"],
      answer: 0,
      explanation: "Untrusted public networks can expose sensitive information.",
    ),
    QuizQuestion(
      question: "You lose your phone with banking apps installed. What should you do first?",
      options: ["Contact your bank and mobile provider to secure access", "Wait a week", "Post your passwords", "Ignore it"],
      answer: 0,
      explanation: "Promptly block access and secure accounts and SIM services.",
    ),
    QuizQuestion(
      question: "Why should you verify a payment recipient before sending money?",
      options: ["Transfers may be difficult to reverse", "It increases your credit score", "It guarantees cashback", "It hides your identity"],
      answer: 0,
      explanation: "Checking recipient details helps prevent mistaken transfers.",
    ),
    QuizQuestion(
      question: "A message claims your account will close unless you click now. Best response?",
      options: ["Click the link", "Reply with your PIN", "Use the bank's official app/site to verify", "Forward your OTP"],
      answer: 2,
      explanation: "Urgent threats are common phishing tactics; verify independently.",
    ),
  ],
  "Loans": [
    QuizQuestion(
      question: "What is a loan?",
      options: ["Money borrowed that must be repaid", "Free money", "A savings account", "A salary"],
      answer: 0,
      explanation: "A loan is borrowed money that must be repaid, usually with interest.",
    ),
    QuizQuestion(
      question: "What is the principal amount?",
      options: ["The interest paid", "The original amount borrowed", "A late fee", "The monthly income"],
      answer: 1,
      explanation: "Principal is the original amount borrowed before interest.",
    ),
    QuizQuestion(
      question: "What happens if you miss loan payments?",
      options: ["Your loan disappears", "Your interest becomes zero", "You may face penalties and credit-score damage", "You receive a reward"],
      answer: 2,
      explanation: "Missing repayments can lead to penalties and affect credit history.",
    ),
    QuizQuestion(
      question: "What is collateral?",
      options: ["An asset pledged as security for a loan", "A monthly salary", "A bank password", "A savings goal"],
      answer: 0,
      explanation: "Collateral is an asset a lender may claim if a secured loan is not repaid.",
    ),
    QuizQuestion(
      question: "What is an EMI?",
      options: ["Equated Monthly Instalment", "Extra Money Income", "Estimated Market Interest", "Electronic Money Identity"],
      answer: 0,
      explanation: "EMI is a fixed periodic repayment amount, commonly monthly.",
    ),
    QuizQuestion(
      question: "If you borrow ₹10,000 and repay ₹11,000 in total, how much extra did you pay?",
      options: ["₹100", "₹500", "₹1,000", "₹2,000"],
      answer: 2,
      explanation: "₹11,000 minus ₹10,000 is ₹1,000.",
    ),
    QuizQuestion(
      question: "What does a credit score help lenders assess?",
      options: ["Credit repayment history and risk", "Your favourite subject", "Your phone model", "Your savings goal"],
      answer: 0,
      explanation: "A credit score summarises information about borrowing and repayment.",
    ),
    QuizQuestion(
      question: "Which loan usually has a lower rate, all else equal?",
      options: ["A secured loan with suitable collateral", "An unsecured loan", "A payday loan", "A loan with hidden fees"],
      answer: 0,
      explanation: "Collateral can reduce lender risk, though terms vary.",
    ),
    QuizQuestion(
      question: "Why read loan terms before signing?",
      options: ["To understand rates, fees and repayment conditions", "To make the process longer", "Because terms never matter", "To avoid knowing the EMI"],
      answer: 0,
      explanation: "The agreement explains the obligations and total cost.",
    ),
    QuizQuestion(
      question: "What is a late payment fee?",
      options: ["A charge for paying after the due date", "A savings reward", "A loan discount", "A tax refund"],
      answer: 0,
      explanation: "Lenders may charge fees when repayments are late.",
    ),
    QuizQuestion(
      question: "A ₹50,000 loan charges 10% simple annual interest. Approximate one-year interest?",
      options: ["₹500", "₹2,500", "₹5,000", "₹10,000"],
      answer: 2,
      explanation: "10% of ₹50,000 is ₹5,000.",
    ),
    QuizQuestion(
      question: "Why compare the total amount payable, not just EMI?",
      options: ["A smaller EMI can come with a longer term and higher total cost", "EMI tells you every fee", "Total payable is always identical", "Loan term has no effect"],
      answer: 0,
      explanation: "A longer repayment term can increase total interest.",
    ),
    QuizQuestion(
      question: "What is a floating-rate loan?",
      options: ["A loan whose interest rate can change", "A loan with no repayment", "A loan paid only in cash", "A loan with guaranteed zero fees"],
      answer: 0,
      explanation: "The interest rate may change with a benchmark or lender reset.",
    ),
    QuizQuestion(
      question: "Before taking a loan, what should you assess?",
      options: ["Whether repayments fit your budget", "Only the advertised EMI", "Whether a friend has one", "The lender's logo"],
      answer: 0,
      explanation: "Affordability means checking income, expenses and repayment ability.",
    ),
    QuizQuestion(
      question: "What is the risk of borrowing to repay another unaffordable loan?",
      options: ["Debt can grow into a cycle", "All interest disappears", "Credit score always rises", "It guarantees lower costs"],
      answer: 0,
      explanation: "Repeated borrowing can deepen financial difficulty.",
    ),
  ],
  "Investments": [
    QuizQuestion(
      question: "What is a stock?",
      options: ["A type of bank loan", "A grocery product", "A monthly bill", "A share of ownership in a company"],
      answer: 3,
      explanation: "Buying a stock means owning a small share of a company.",
    ),
    QuizQuestion(
      question: "What is diversification?",
      options: ["Investing all money in one stock", "Spreading investments across different assets", "Avoiding all investments", "Borrowing to invest"],
      answer: 1,
      explanation: "Diversification spreads risk across different investments.",
    ),
    QuizQuestion(
      question: "Which statement about investments is correct?",
      options: ["All investments guarantee profit", "Stocks never lose value", "Investments involve risk", "Returns are always fixed"],
      answer: 2,
      explanation: "Investment values can rise or fall, so returns are not guaranteed.",
    ),
    QuizQuestion(
      question: "What is a dividend?",
      options: ["A portion of company profit distributed to shareholders", "A bank loan fee", "A tax penalty", "A stock market holiday"],
      answer: 0,
      explanation: "Some companies distribute part of their profits to shareholders.",
    ),
    QuizQuestion(
      question: "What is a stock exchange?",
      options: ["A marketplace where securities are traded", "A savings jar", "A loan agreement", "A payment password"],
      answer: 0,
      explanation: "Stock exchanges provide a regulated marketplace for trading securities.",
    ),
    QuizQuestion(
      question: "If you buy one share for ₹100 and sell it for ₹120, what is the gain before costs?",
      options: ["₹10", "₹20", "₹100", "₹120"],
      answer: 1,
      explanation: "₹120 minus ₹100 is a ₹20 gain.",
    ),
    QuizQuestion(
      question: "What is a mutual fund?",
      options: ["A pool of money invested in a portfolio", "A personal loan", "A bank PIN", "A fixed monthly bill"],
      answer: 0,
      explanation: "A mutual fund pools investors' money and invests according to its objective.",
    ),
    QuizQuestion(
      question: "What does risk tolerance mean?",
      options: ["How much investment uncertainty or loss you can handle", "How much tax you pay", "How many apps you own", "How often you check prices"],
      answer: 0,
      explanation: "Risk tolerance reflects your ability and willingness to handle fluctuations.",
    ),
    QuizQuestion(
      question: "Why might an investor use an index fund?",
      options: ["To track the performance of a market index", "To guarantee profit", "To avoid all market risk", "To borrow shares"],
      answer: 0,
      explanation: "Index funds aim to follow a chosen market index.",
    ),
    QuizQuestion(
      question: "What is liquidity?",
      options: ["How easily an asset can be converted to cash", "The company's logo", "The annual tax rate", "A guaranteed return"],
      answer: 0,
      explanation: "Liquid assets can generally be sold or converted to cash quickly.",
    ),
    QuizQuestion(
      question: "You invest ₹2,000 and its value falls by 10%. What is it worth?",
      options: ["₹1,600", "₹1,800", "₹1,900", "₹2,200"],
      answer: 1,
      explanation: "A 10% fall is ₹200, leaving ₹1,800.",
    ),
    QuizQuestion(
      question: "What is the main benefit of a long investment horizon?",
      options: ["More time to ride out market fluctuations", "No chance of loss", "Guaranteed high returns", "No need to diversify"],
      answer: 0,
      explanation: "A longer horizon can give investments more time to recover, but risk remains.",
    ),
    QuizQuestion(
      question: "What does a bond generally represent?",
      options: ["A loan made by an investor to an issuer", "Ownership of a house", "A bank password", "A shopping coupon"],
      answer: 0,
      explanation: "Bond investors lend money to an issuer in return for promised payments.",
    ),
    QuizQuestion(
      question: "Why is investing all your money in one company risky?",
      options: ["Your outcome depends heavily on one company's performance", "It guarantees diversification", "It removes market risk", "It guarantees dividends"],
      answer: 0,
      explanation: "Concentration makes a portfolio more exposed to one company.",
    ),
    QuizQuestion(
      question: "What is the difference between saving and investing?",
      options: ["Investing usually involves risk in pursuit of returns; saving prioritises access and stability", "They are exactly the same", "Saving always loses money", "Investing guarantees returns"],
      answer: 0,
      explanation: "Investing accepts risk to seek growth; savings are typically more accessible and stable.",
    ),
  ],
};

// LOCAL PROGRESS STORAGE
class FinoraProgress {
  int xp;
  int streak;
  int quizzes;
  int correct;
  int answered;
  String lastActiveDate;
  Map<String, int> categoryXP;

  FinoraProgress({
    this.xp = 0,
    this.streak = 0,
    this.quizzes = 0,
    this.correct = 0,
    this.answered = 0,
    this.lastActiveDate = '',
    Map<String, int>? categoryXP,
  }) : categoryXP = categoryXP ?? {}; 

  int levelFor(String category) => ((categoryXP[category] ?? 0) ~/ 100) + 1;
  int xpInLevelFor(String category) => (categoryXP[category] ?? 0) % 100;
  int xpFor(String category) => categoryXP[category] ?? 0;
  double get accuracy => answered == 0 ? 0 : correct / answered;

  static Future<FinoraProgress> load() async {
    final prefs = await SharedPreferences.getInstance();
    return FinoraProgress(
      xp: prefs.getInt('finora_xp') ?? 0,
      streak: prefs.getInt('finora_streak') ?? 0,
      quizzes: prefs.getInt('finora_quizzes') ?? 0,
      correct: prefs.getInt('finora_correct') ?? 0,
      answered: prefs.getInt('finora_answered') ?? 0,
      lastActiveDate: prefs.getString('finora_last_active') ?? '',
      categoryXP: {
        for (final category in quizData.keys)
          category: prefs.getInt('finora_category_xp_${category.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}') ?? 0,
      },
    );
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('finora_xp', xp);
    await prefs.setInt('finora_streak', streak);
    await prefs.setInt('finora_quizzes', quizzes);
    await prefs.setInt('finora_correct', correct);
    await prefs.setInt('finora_answered', answered);
    await prefs.setString('finora_last_active', lastActiveDate);
    for (final entry in categoryXP.entries) {
      final key = entry.key.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_');
      await prefs.setInt('finora_category_xp_$key', entry.value);
    }
  }

  void recordQuiz(String category, int earnedXP, int score, int total) {
    xp += earnedXP;
    categoryXP[category] = (categoryXP[category] ?? 0) + earnedXP;
    quizzes++;
    correct += score;
    answered += total;

    final now = DateTime.now();
    final today = '${now.year}-${now.month}-${now.day}';
    final yesterdayDate = now.subtract(const Duration(days: 1));
    final yesterday =
        '${yesterdayDate.year}-${yesterdayDate.month}-${yesterdayDate.day}';

    if (lastActiveDate == today) {
      // A second quiz on the same day does not increase the streak.
    } else if (lastActiveDate == yesterday) {
      streak++;
    } else {
      streak = 1;
    }
    lastActiveDate = today;
  }

  List<String> get unlockedBadges {
    final badges = <String>[];
    if (quizzes >= 1) badges.add('First Quiz');
    if (xp >= 100) badges.add('XP Explorer');
    if (quizzes >= 5) badges.add('Quiz Enthusiast');
    if (streak >= 3) badges.add('3-Day Streak');
    if (streak >= 7) badges.add('Week Warrior');
    if (accuracy >= 0.8 && answered >= 5) badges.add('Sharp Thinker');
    if (xp >= 500) badges.add('XP Collector');
    return badges;
  }
}

class FinoraApp extends StatelessWidget {
  const FinoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FINORA',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: lavender,
        colorScheme: ColorScheme.fromSeed(seedColor: purple),
        appBarTheme: const AppBarTheme(
          backgroundColor: lavender,
          foregroundColor: darkText,
          elevation: 0,
        ),
      ),
      home: const QuizHomeScreen(),
    );
  }
}

// HOME / CATEGORY SCREEN
class QuizHomeScreen extends StatefulWidget {
  const QuizHomeScreen({super.key});

  @override
  State<QuizHomeScreen> createState() => _QuizHomeScreenState();
}

class _QuizHomeScreenState extends State<QuizHomeScreen> {
  FinoraProgress progress = FinoraProgress();
  bool isLoadingProgress = true;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final saved = await FinoraProgress.load();
    if (!mounted) return;
    setState(() {
      progress = saved;
      isLoadingProgress = false;
    });
  }

  Future<void> _recordQuiz(String category, int xp, int score, int total) async {
    setState(() {
      progress.recordQuiz(category, xp, score, total);
    });
    await progress.save();
  }

  void _openProgress() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProgressScreen(progress: progress),
      ),
    );
  }

  final List<Map<String, dynamic>> categories = [
    {'name': 'Budgeting', 'icon': Icons.account_balance_wallet_rounded},
    {'name': 'Saving', 'icon': Icons.savings_rounded},
    {'name': 'Banking & Interest', 'icon': Icons.account_balance_rounded},
    {'name': 'Digital Safety', 'icon': Icons.security_rounded},
    {'name': 'Loans', 'icon': Icons.payments_rounded},
    {'name': 'Investments', 'icon': Icons.trending_up_rounded},
  ];

  void startQuiz() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategorySelectionScreen(
          categories: categories,
          progress: progress,
          onQuizCompleted: (category, xp, score, total) {
            _recordQuiz(category, xp, score, total);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'FINORA',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: purple,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        'Learn. Practice. Grow.',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    backgroundColor: Color(0xFFE8DEFF),
                    child: Icon(Icons.person_rounded, color: purple),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                'Hey there! 👋',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Ready to level up your money skills?',
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFEDE6FF), Color(0xFFF8F3FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    const FinoMascot(size: 104, mood: FinoMood.happy),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('NORA', style: TextStyle(color: purple, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1.3)),
                          SizedBox(height: 4),
                          Text('Your money-learning buddy!', style: TextStyle(color: darkText, fontSize: 17, fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text('Let’s learn something smart today. ✨', style: TextStyle(color: Colors.black54, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LeaderboardScreen(myXP: progress.xp))),
                  icon: const Icon(Icons.leaderboard_rounded),
                  label: const Text('View Leaderboard'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: purple,
                    side: const BorderSide(color: lightPurple),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _statCard(Icons.bolt_rounded, 'YOUR XP', '${progress.xp} XP'),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _statCard(
                      Icons.local_fire_department_rounded,
                      'DAILY STREAK',
                      '${progress.streak} Days',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _openProgress,
                  icon: const Icon(Icons.insights_rounded),
                  label: const Text('View My Progress'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: purple,
                    side: const BorderSide(color: lightPurple),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton.icon(
                  onPressed: startQuiz,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Start Quiz', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: purple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _categoryMascot(String category) {
    switch (category) {
      case 'Budgeting':
        return '🦉';
      case 'Saving':
        return '🐷';
      case 'Banking & Interest':
        return '🐻';
      case 'Digital Safety':
        return '🦊';
      case 'Loans':
        return '🐼';
      case 'Investments':
        return '🐸';
      default:
        return '🐣';
    }
  }

  Widget _statCard(IconData icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: purple, size: 26),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              color: darkText,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// CATEGORY SELECTION SCREEN
class CategorySelectionScreen extends StatelessWidget {
  final List<Map<String, dynamic>> categories;
  final FinoraProgress progress;
  final void Function(String category, int xp, int score, int total) onQuizCompleted;

  const CategorySelectionScreen({
    super.key,
    required this.categories,
    required this.progress,
    required this.onQuizCompleted,
  });

  String _animal(String category) {
    switch (category) {
      case 'Budgeting': return '🦉';
      case 'Saving': return '🐷';
      case 'Banking & Interest': return '🐻';
      case 'Digital Safety': return '🦊';
      case 'Loans': return '🐼';
      case 'Investments': return '🐸';
      default: return '🐣';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose a vertical')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('What would you like to practise?', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: darkText)),
            const SizedBox(height: 6),
            const Text('Every topic has its own level and progress bar.', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            ...categories.map((category) {
              final name = category['name'] as String;
              final xp = progress.xpFor(name);
              final level = progress.levelFor(name);
              final withinLevel = progress.xpInLevelFor(name);
              return Container(
                margin: const EdgeInsets.only(bottom: 13),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE9E2F8))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Container(width: 46, height: 46, alignment: Alignment.center, decoration: const BoxDecoration(color: palePurple, shape: BoxShape.circle), child: Text(_animal(name), style: const TextStyle(fontSize: 25))),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: darkText)),
                        Text('Level $level  •  $xp XP earned', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      ])),
                      const Icon(Icons.chevron_right_rounded, color: purple),
                    ]),
                    const SizedBox(height: 13),
                    ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(value: withinLevel / 100, minHeight: 8, backgroundColor: const Color(0xFFE7DFFC), color: purple)),
                    const SizedBox(height: 6),
                    Text('$withinLevel/100 XP to Level ${level + 1}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                    const SizedBox(height: 10),
                    SizedBox(width: double.infinity, child: ElevatedButton.icon(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryJourneyScreen(
                        category: name,
                        animal: _animal(name),
                        progress: progress,
                        onQuizCompleted: onQuizCompleted,
                      ))),
                      icon: const Icon(Icons.route_rounded, size: 18),
                      label: const Text('Explore learning path'),
                      style: ElevatedButton.styleFrom(backgroundColor: purple, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    )),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// VISUAL LEVEL UNLOCK JOURNEY
class CategoryJourneyScreen extends StatelessWidget {
  final String category;
  final String animal;
  final FinoraProgress progress;
  final void Function(String category, int xp, int score, int total) onQuizCompleted;

  const CategoryJourneyScreen({
    super.key,
    required this.category,
    required this.animal,
    required this.progress,
    required this.onQuizCompleted,
  });

  static const List<String> levelNames = [
    'Money Rookie',
    'Smart Explorer',
    'Money Builder',
    'Finance Pro',
    'Money Master',
  ];

  @override
  Widget build(BuildContext context) {
    final earned = progress.xpFor(category);
    final currentLevel = progress.levelFor(category);
    final currentProgress = progress.xpInLevelFor(category);

    return Scaffold(
      backgroundColor: lavender,
      appBar: AppBar(
        title: Text('$category Journey'),
        backgroundColor: lavender,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [purple, Color(0xFF9278E5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    width: 62,
                    height: 62,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      shape: BoxShape.circle,
                    ),
                    child: Text(animal, style: const TextStyle(fontSize: 36)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('YOUR LEARNING ADVENTURE', style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 1.1, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 5),
                        Text(category, style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('$earned XP collected • Level $currentLevel', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Your path', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: darkText)),
                Text('$currentProgress / 100 XP', style: const TextStyle(color: purple, fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 5),
            const Text('Complete a level to unlock the next milestone.', style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 14),
            SizedBox(
              height: 590,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: JourneyPathPainter(),
                        ),
                      ),
                      for (int i = 0; i < 5; i++)
                        Positioned(
                          top: 8.0 + i * 112,
                          left: i.isEven ? 4 : null,
                          right: i.isOdd ? 4 : null,
                          child: SizedBox(
                            width: constraints.maxWidth * 0.69,
                            child: _journeyNode(context, i, earned),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE9E2F8))),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb_rounded, color: gold, size: 25),
                  const SizedBox(width: 10),
                  const Expanded(child: Text('Tip: Every quiz earns XP. Keep practising to move along your path!', style: TextStyle(color: darkText, fontSize: 12, height: 1.4))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _journeyNode(BuildContext context, int index, int earned) {
    final level = index + 1;
    final requiredXP = index * 100;
    final completed = earned >= level * 100;
    final unlocked = earned >= requiredXP;
    final current = unlocked && !completed;
    final Color nodeColor = completed ? const Color(0xFF55B88A) : current ? purple : const Color(0xFFD8D2E5);

    return GestureDetector(
      onTap: unlocked
          ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => QuizScreen(category: category, onQuizCompleted: onQuizCompleted)))
          : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: current ? purple : completed ? const Color(0xFFB9E5D1) : const Color(0xFFE5E0ED), width: current ? 2 : 1),
          boxShadow: [BoxShadow(color: nodeColor.withOpacity(current ? 0.15 : 0.07), blurRadius: 12, offset: const Offset(0, 5))],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: nodeColor.withOpacity(0.13), shape: BoxShape.circle, border: Border.all(color: nodeColor, width: 2)),
              child: Icon(completed ? Icons.check_rounded : unlocked ? Icons.star_rounded : Icons.lock_rounded, color: nodeColor, size: 25),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('LEVEL $level', style: TextStyle(color: nodeColor, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  const SizedBox(height: 2),
                  Text(levelNames[index], maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: darkText, fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 3),
                  Text(completed ? 'Completed!' : unlocked ? (current ? 'You are here • $earned XP' : 'Ready to explore') : 'Unlock at $requiredXP XP', style: const TextStyle(color: Colors.grey, fontSize: 9)),
                ],
              ),
            ),
            if (unlocked) Icon(completed ? Icons.check_circle_rounded : Icons.play_circle_fill_rounded, color: nodeColor, size: 23),
          ],
        ),
      ),
    );
  }
}

class JourneyPathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFCFC1F1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    final centers = <Offset>[];
    for (int i = 0; i < 5; i++) {
      final x = i.isEven ? size.width * 0.35 : size.width * 0.65;
      centers.add(Offset(x, 48 + i * 112));
    }
    final path = Path()..moveTo(centers.first.dx, centers.first.dy);
    for (int i = 1; i < centers.length; i++) {
      final previous = centers[i - 1];
      final current = centers[i];
      path.cubicTo(previous.dx, previous.dy + 55, current.dx, current.dy - 55, current.dx, current.dy);
    }
    canvas.drawPath(path, paint);

    final dotPaint = Paint()..color = const Color(0xFFB69AF5);
    for (final point in centers) {
      canvas.drawCircle(point, 5, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// QUIZ / MCQ SCREEN
class QuizScreen extends StatefulWidget {
  final String category;
  final void Function(String category, int xp, int score, int total) onQuizCompleted;

  const QuizScreen({
    super.key,
    required this.category,
    required this.onQuizCompleted,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  int? selectedAnswer;
  int score = 0;
  bool answered = false;
  bool isLoading = true;
  int currentCombo = 0;
  int bestCombo = 0;
  int quizAttempt = 0;
  late List<QuizQuestion> questions;

  @override
  void initState() {
    super.initState();
    _loadRotatingQuestions();
  }

  Future<void> _loadRotatingQuestions() async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'finora_${widget.category.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}_cursor';
    final cursor = prefs.getInt(key) ?? 0;
    final bank = quizData[widget.category] ?? quizData['Budgeting']!;
    // The bank is arranged as 5 Easy, 5 Medium and 5 Hard questions.
    // Each attempt takes the next five; the sequence is saved across app restarts.
    final selected = List<QuizQuestion>.generate(
      5,
      (i) => bank[(cursor + i) % bank.length],
    );
    final nextCursor = (cursor + 5) % bank.length;
    await prefs.setInt(key, nextCursor);
    await prefs.setInt(
      'finora_${widget.category.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}_attempts',
      (prefs.getInt('finora_${widget.category.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}_attempts') ?? 0) + 1,
    );
    if (!mounted) return;
    setState(() {
      questions = selected;
      quizAttempt = cursor ~/ 5;
      isLoading = false;
    });
  }

  String get difficultyLabel {
    final level = (quizAttempt % 3);
    return level == 0 ? 'EASY' : level == 1 ? 'MEDIUM' : 'HARD';
  }

  void checkAnswer(int index) {
    if (answered) return;
    setState(() {
      selectedAnswer = index;
      answered = true;
      if (index == questions[currentQuestion].answer) {
        score++;
        currentCombo++;
        if (currentCombo > bestCombo) bestCombo = currentCombo;
      } else {
        currentCombo = 0;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
        answered = false;
      });
      return;
    }

    final perfectBonus = score == questions.length ? 25 : 0;
    final comboBonus = bestCombo >= 3 ? 10 : 0;
    final earnedXP = (score * 10) + 20 + perfectBonus + comboBonus;
    widget.onQuizCompleted(widget.category, earnedXP, score, questions.length);
    final navigator = Navigator.of(context);

    navigator.pushReplacement(
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          category: widget.category,
          score: score,
          total: questions.length,
          earnedXP: earnedXP,
          onRetry: () {
            navigator.pushReplacement(
              MaterialPageRoute(
                builder: (_) => QuizScreen(
                  category: widget.category,
                  onQuizCompleted: widget.onQuizCompleted,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: purple)),
      );
    }
    final question = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.category,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: purple),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'QUESTION ${currentQuestion + 1} OF 5',
                    style: const TextStyle(
                      color: purple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '$score correct',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: palePurple,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$difficultyLabel LEVEL',
                  style: const TextStyle(
                    color: purple,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: (currentQuestion + 1) / questions.length,
                  minHeight: 9,
                  backgroundColor: const Color(0xFFE7DFFC),
                  color: purple,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'TEST YOUR KNOWLEDGE',
                style: TextStyle(
                  color: lightPurple,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                question.question,
                style: const TextStyle(
                  fontSize: 23,
                  height: 1.4,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 28),
              ...List.generate(question.options.length, (index) {
                final isCorrect = index == question.answer;
                final isSelected = selectedAnswer == index;

                Color background = Colors.white;
                Color border = const Color(0xFFE9E2F8);

                if (answered && isCorrect) {
                  background = const Color(0xFFE0F5E8);
                  border = Colors.green;
                } else if (answered && isSelected) {
                  background = const Color(0xFFFFE6E6);
                  border = Colors.red;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 13),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => checkAnswer(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: double.infinity,
                      padding: const EdgeInsets.all(17),
                      decoration: BoxDecoration(
                        color: background,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: border, width: 1.5),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              question.options[index],
                              style: const TextStyle(
                                color: darkText,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (answered && isCorrect)
                            const Icon(Icons.check_circle, color: Colors.green),
                          if (answered && isSelected && !isCorrect)
                            const Icon(Icons.cancel, color: Colors.red),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              if (answered) ...[
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: palePurple, borderRadius: BorderRadius.circular(18)),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      FinoMascot(size: 76, mood: selectedAnswer == question.answer ? FinoMood.celebrate : FinoMood.encourage),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          '${selectedAnswer == question.answer ? 'Purr-fect! 🎉' : 'Keep going! 💜'}\n${question.explanation}',
                          style: const TextStyle(color: darkText, height: 1.45),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: answered ? nextQuestion : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: purple,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: lightPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    currentQuestion == questions.length - 1
                        ? 'See Results'
                        : 'Next Question →',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}


// PROGRESS DASHBOARD
class ProgressScreen extends StatelessWidget {
  final FinoraProgress progress;

  const ProgressScreen({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final badges = <Map<String, dynamic>>[
      {'name': 'First Quiz', 'detail': 'Complete your first quiz', 'icon': Icons.flag_rounded, 'unlocked': progress.quizzes >= 1},
      {'name': 'XP Explorer', 'detail': 'Earn 100 XP', 'icon': Icons.bolt_rounded, 'unlocked': progress.xp >= 100},
      {'name': 'Quiz Enthusiast', 'detail': 'Complete 5 quizzes', 'icon': Icons.auto_awesome_rounded, 'unlocked': progress.quizzes >= 5},
      {'name': '3-Day Streak', 'detail': 'Learn 3 days in a row', 'icon': Icons.local_fire_department_rounded, 'unlocked': progress.streak >= 3},
      {'name': 'Week Warrior', 'detail': 'Reach a 7-day streak', 'icon': Icons.military_tech_rounded, 'unlocked': progress.streak >= 7},
      {'name': 'Sharp Thinker', 'detail': 'Reach 80% accuracy (5+ questions)', 'icon': Icons.psychology_rounded, 'unlocked': progress.accuracy >= 0.8 && progress.answered >= 5},
      {'name': 'XP Collector', 'detail': 'Earn 500 total XP', 'icon': Icons.workspace_premium_rounded, 'unlocked': progress.xp >= 500},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('My Progress')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [purple, Color(0xFF8B70DF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('YOUR FINORA JOURNEY', style: TextStyle(color: Colors.white70, letterSpacing: 1, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Text('${progress.xp} total XP', style: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  const Text('Your levels grow separately in each vertical.', style: TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text('Your vertical levels', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: darkText)),
            const SizedBox(height: 12),
            ...quizData.keys.map((category) {
              final xp = progress.xpFor(category);
              final level = progress.levelFor(category);
              final current = progress.xpInLevelFor(category);
              return Container(
                margin: const EdgeInsets.only(bottom: 11),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: const Color(0xFFE9E2F8))),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Expanded(child: Text(category, style: const TextStyle(fontWeight: FontWeight.bold, color: darkText))),
                    Text('Level $level', style: const TextStyle(color: purple, fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 9),
                  ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(value: current / 100, minHeight: 8, backgroundColor: const Color(0xFFE7DFFC), color: purple)),
                  const SizedBox(height: 5),
                  Text('$current/100 XP to next level  •  $xp total in this vertical', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                ]),
              );
            }),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _metric('🔥', '${progress.streak}', 'Day streak')),
                const SizedBox(width: 12),
                Expanded(child: _metric('📝', '${progress.quizzes}', 'Quizzes')),
                const SizedBox(width: 12),
                Expanded(child: _metric('🎯', '${(progress.accuracy * 100).round()}%', 'Accuracy')),
              ],
            ),
            const SizedBox(height: 28),
            const Text('Achievements', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: darkText)),
            const SizedBox(height: 6),
            const Text('Unlock badges as you keep learning.', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 14),
            ...badges.map((badge) {
              final unlocked = badge['unlocked'] as bool;
              return Container(
                margin: const EdgeInsets.only(bottom: 11),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(color: unlocked ? lightPurple : const Color(0xFFEAE6F2)),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: unlocked ? palePurple : const Color(0xFFF1F0F4),
                      child: Icon(badge['icon'] as IconData, color: unlocked ? purple : Colors.grey),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(badge['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold, color: darkText)),
                          const SizedBox(height: 3),
                          Text(badge['detail'] as String, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    Icon(unlocked ? Icons.check_circle_rounded : Icons.lock_outline_rounded, color: unlocked ? Colors.green : Colors.grey),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _metric(String emoji, String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17)),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 7),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: darkText)),
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}


// NORA — FINORA'S PURPLE-HOODIE CAT MASCOT
// Drawn directly in Flutter so no image assets or extra packages are required.
enum FinoMood { happy, thinking, celebrate, encourage }

class FinoMascot extends StatelessWidget {
  final double size;
  final FinoMood mood;
  const FinoMascot({super.key, this.size = 110, this.mood = FinoMood.happy});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size,
    height: size,
    child: CustomPaint(painter: _FinoPainter(mood)),
  );
}

class _FinoPainter extends CustomPainter {
  final FinoMood mood;
  _FinoPainter(this.mood);

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 120;
    final sy = size.height / 120;
    canvas.save();
    canvas.scale(sx, sy);
    final hoodie = Paint()..color = const Color(0xFF7655D6);
    final fur = Paint()..color = const Color(0xFFB99AF2);
    final cream = Paint()..color = const Color(0xFFFFF4E8);
    final pink = Paint()..color = const Color(0xFFF3A9C6);
    final dark = Paint()..color = const Color(0xFF382B54);
    final goldPaint = Paint()..color = gold;
    // Hoodie body and hood.
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(17, 59, 86, 59), const Radius.circular(28)), hoodie);
    canvas.drawCircle(const Offset(60, 65), 43, hoodie);
    // Ears and inner ears.
    final ears = Path()..moveTo(24, 40)..lineTo(27, 5)..lineTo(53, 25)..close()
      ..moveTo(67, 25)..lineTo(94, 5)..lineTo(97, 41)..close();
    canvas.drawPath(ears, fur);
    final inner = Path()..moveTo(31, 29)..lineTo(32, 14)..lineTo(45, 27)..close()
      ..moveTo(76, 27)..lineTo(89, 14)..lineTo(90, 30)..close();
    canvas.drawPath(inner, pink);
    // Face.
    canvas.drawOval(const Rect.fromLTWH(25, 22, 70, 72), cream);
    // Eyes.
    if (mood == FinoMood.thinking) {
      canvas.drawOval(const Rect.fromLTWH(40, 49, 7, 11), dark);
      canvas.drawOval(const Rect.fromLTWH(72, 45, 7, 11), dark);
    } else {
      canvas.drawCircle(const Offset(44, 53), 4.2, dark);
      canvas.drawCircle(const Offset(76, 53), 4.2, dark);
      final shine = Paint()..color = Colors.white;
      canvas.drawCircle(const Offset(45, 51), 1.4, shine);
      canvas.drawCircle(const Offset(77, 51), 1.4, shine);
    }
    canvas.drawCircle(const Offset(33, 64), 4, pink);
    canvas.drawCircle(const Offset(87, 64), 4, pink);
    final nose = Path()..moveTo(57, 63)..quadraticBezierTo(60, 59, 63, 63)..quadraticBezierTo(60, 68, 57, 63);
    canvas.drawPath(nose, Paint()..color = const Color(0xFFDA8BAA));
    final mouth = Paint()..color = const Color(0xFF382B54)..style = PaintingStyle.stroke..strokeWidth = 1.5..strokeCap = StrokeCap.round;
    canvas.drawArc(const Rect.fromLTWH(55, 64, 5, 5), 0, 1.5, false, mouth);
    canvas.drawArc(const Rect.fromLTWH(60, 64, 5, 5), 1.6, 1.5, false, mouth);
    // Hoodie strings and golden growth-chart badge.
    final stringPaint = Paint()..color = const Color(0xFFE8DFFF)..strokeWidth = 2..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(49, 91), const Offset(46, 103), stringPaint);
    canvas.drawLine(const Offset(71, 91), const Offset(74, 103), stringPaint);
    canvas.drawCircle(const Offset(60, 101), 9, goldPaint);
    final chart = Paint()..color = purple..strokeWidth = 1.8..strokeCap = StrokeCap.round..style = PaintingStyle.stroke;
    final chartPath = Path()..moveTo(54, 104)..lineTo(58, 100)..lineTo(61, 102)..lineTo(66, 96);
    canvas.drawPath(chartPath, chart);
    if (mood == FinoMood.celebrate) {
      canvas.drawCircle(const Offset(12, 20), 3, goldPaint);
      canvas.drawCircle(const Offset(108, 25), 3, goldPaint);
      canvas.drawCircle(const Offset(13, 83), 2.5, Paint()..color = lightPurple);
      canvas.drawCircle(const Offset(107, 80), 2.5, Paint()..color = lightPurple);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _FinoPainter oldDelegate) => oldDelegate.mood != mood;
}

// LEADERBOARD — SAMPLE RANKINGS UNTIL THE TEAM BACKEND IS CONNECTED
class LeaderboardScreen extends StatefulWidget {
  final int myXP;
  const LeaderboardScreen({super.key, required this.myXP});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  String period = 'Weekly';

  List<Map<String, dynamic>> get entries {
    final multiplier = period == 'Monthly' ? 4 : period == 'All time' ? 12 : 1;
    final rows = <Map<String, dynamic>>[
      {'name': 'Aarav', 'xp': 860 * multiplier, 'avatar': '🧑🏻‍🚀'},
      {'name': 'Meera', 'xp': 740 * multiplier, 'avatar': '👩🏽‍🎨'},
      {'name': 'Ishaan', 'xp': 620 * multiplier, 'avatar': '🧑🏽‍💻'},
      {'name': 'You', 'xp': widget.myXP, 'avatar': '🐱', 'you': true},
      {'name': 'Anaya', 'xp': 480 * multiplier, 'avatar': '👩🏻‍🎓'},
      {'name': 'Kabir', 'xp': 350 * multiplier, 'avatar': '🧑🏾‍🎤'},
      {'name': 'Riya', 'xp': 290 * multiplier, 'avatar': '👩🏼‍💼'},
    ];
    rows.sort((a, b) => (b['xp'] as int).compareTo(a['xp'] as int));
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final ranked = entries;
    final myRank = ranked.indexWhere((e) => e['you'] == true) + 1;
    return Scaffold(
      appBar: AppBar(title: const Text('Leaderboard', style: TextStyle(fontWeight: FontWeight.bold))),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(gradient: const LinearGradient(colors: [purple, Color(0xFF9679E8)]), borderRadius: BorderRadius.circular(22)),
              child: Row(children: [
                const FinoMascot(size: 92, mood: FinoMood.celebrate),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Climb the FINORA ranks!', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Text('You are #$myRank right now. Keep earning XP!', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                ])),
              ]),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(color: const Color(0xFFEDE6FF), borderRadius: BorderRadius.circular(14)),
              child: Row(children: ['Weekly', 'Monthly', 'All time'].map((label) => Expanded(child: GestureDetector(
                onTap: () => setState(() => period = label),
                child: AnimatedContainer(duration: const Duration(milliseconds: 180), padding: const EdgeInsets.symmetric(vertical: 11), decoration: BoxDecoration(color: period == label ? Colors.white : Colors.transparent, borderRadius: BorderRadius.circular(11)), child: Text(label, textAlign: TextAlign.center, style: TextStyle(color: period == label ? purple : Colors.grey[700], fontWeight: FontWeight.bold, fontSize: 12))),
              ))).toList()),
            ),
            const SizedBox(height: 12),
            const Text('TOP LEARNERS', style: TextStyle(color: purple, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
            const SizedBox(height: 8),
            ...ranked.asMap().entries.map((entry) {
              final rank = entry.key + 1;
              final person = entry.value;
              final isYou = person['you'] == true;
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                decoration: BoxDecoration(color: isYou ? const Color(0xFFEDE6FF) : Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: isYou ? lightPurple : const Color(0xFFECE7F4), width: isYou ? 1.6 : 1)),
                child: Row(children: [
                  SizedBox(width: 28, child: Text(rank == 1 ? '🥇' : rank == 2 ? '🥈' : rank == 3 ? '🥉' : '#$rank', style: const TextStyle(fontWeight: FontWeight.bold, color: darkText))),
                  CircleAvatar(radius: 21, backgroundColor: palePurple, child: Text(person['avatar'] as String, style: const TextStyle(fontSize: 20))),
                  const SizedBox(width: 12),
                  Expanded(child: Text(isYou ? 'You (NORA fan!)' : person['name'] as String, style: TextStyle(fontWeight: FontWeight.bold, color: isYou ? purple : darkText))),
                  Text('${person['xp']} XP', style: const TextStyle(fontWeight: FontWeight.w800, color: purple)),
                ]),
              );
            }),
            const SizedBox(height: 8),
            const Text('Demo leaderboard • Live class rankings will appear after backend integration.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 11, height: 1.4)),
          ],
        ),
      ),
    );
  }
}

// RESULTS SCREEN
class ResultScreen extends StatelessWidget {
  final String category;
  final int score;
  final int total;
  final int earnedXP;
  final VoidCallback onRetry;

  const ResultScreen({
    super.key,
    required this.category,
    required this.score,
    required this.total,
    required this.earnedXP,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = total == 0 ? 0 : (score / total * 100).round();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height - 48,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FinoMascot(size: 150, mood: FinoMood.celebrate),
                const SizedBox(height: 8),
                const Icon(Icons.emoji_events_rounded, color: gold, size: 72),
                const SizedBox(height: 22),
                const Text(
                  'Quiz Completed!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  category,
                  style: const TextStyle(color: Colors.grey, fontSize: 16),
                ),
                const SizedBox(height: 32),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '$percentage%',
                        style: const TextStyle(
                          color: purple,
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'YOUR SCORE',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 25),
                      Text(
                        '$score / $total correct answers',
                        style: const TextStyle(
                          color: darkText,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Divider(),
                      const SizedBox(height: 15),
                      const Text(
                        'XP EARNED',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '+$earnedXP XP ⚡',
                        style: const TextStyle(
                          color: purple,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: purple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Back to Home',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: onRetry,
                  child: const Text(
                    'Try Again',
                    style: TextStyle(color: purple),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
