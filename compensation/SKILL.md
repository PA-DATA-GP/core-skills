---
name: compensation
description: "An ontology of compensation. Load the skills ontology, frame, default-frame and feature-weight, in PA-DATA-GP/ontology-skills, with it. Use whenever a task is given to a person, or a chat asks what compensates a person or whether it is enough to retain the person. It holds the features of compensation, from monetary to gratitude, each with one feature weight. The feature weights sum to 1.0. It also holds named frames, such as volunteer and secondary employment, each with its typical feature values. Load it before the person is asked, and even when no one mentions pay, because a volunteer or a colleague is compensated too."
---

# Compensation

v0.47, 27 December 2026

This skill is an instance of an ontology, the ontology of compensation. It depends on four skills in PA-DATA-GP/ontology-skills, which define the concepts, so load all four. The skill ontology says what an ontology and a feature are. The skill frame says what a frame and a feature value are. The skill default-frame says what a default frame is. The skill feature-weight says what a feature weight is and how to find one.

The features here are the things that compensate a person. They are distinct, and their feature weights sum to 1.0. A feature value here runs from 0, none of the feature, to 1, all of it.

## The ontology

A feature weight's kind says where the feature weight comes from. A plug is a figure found online. A guess is made up, because no figure was found. No feature weight is 0. The basis gives the figure as a percent of pay, with its source. The features stand in order of feature weight, heaviest first. Monetary is pay. Benefits are what the company pays for besides pay, and most of them come later or when the person needs them. Company ownership is a share of the company, or a right to one, and it is not a benefit. Overtime pay is being allowed to work overtime for pay. No unpaid overtime is not being forced to work overtime without pay.

To measure a person's feature values, look in the record first, such as the agreement, the payroll and mail. When the record does not settle the value for a feature, ask the person its question. A feature with no question lists its instances, so ask which of them the person has.

```xml
<ontology name="compensation" version="0.47">
  <feature name="Monetary" weight="0.59" kind="plug">
    <basis>the share of direct pay in the usual job, computed from Maestas and others 2018</basis>
    <instance id="wage"/>
    <instance id="salary"/>
    <instance id="fee"/>
    <instance id="stipend"/>
  </feature>
  <feature name="Benefits" weight="0.12" kind="plug">
    <basis>the share of ten days of paid time off in the usual job, 16% of pay, computed from Maestas and others 2018</basis>
    <instance id="paid time off"/>
    <instance id="health insurance"/>
    <instance id="health stipend"/>
    <instance id="pension"/>
    <instance id="retirement contribution"/>
    <instance id="deferred bonus"/>
  </feature>
  <feature name="Minimum block of work" weight="0.0243" kind="plug">
    <basis>25.5% of pay, for a guarantee of at least 100 days of work a year (Dhingra and Machin 2020)</basis>
    <question>Is the person guaranteed a minimum block of work, such as a set number of hours each week?</question>
  </feature>
  <feature name="Company ownership" weight="0.0219" kind="plug">
    <basis>23% of pay, the average of 33% for a startup's stock options, computed from Tong and Wang 2026, and 12.5% that employees took in stock options in place of salary (Hallock 2013)</basis>
    <instance id="stock options"/>
    <instance id="shares that vest"/>
  </feature>
  <feature name="No unpaid overtime" weight="0.0153" kind="plug">
    <basis>16% of pay, to avoid frequent unpaid overtime (Non and others 2019)</basis>
    <question>Is the job free of overtime without pay?</question>
  </feature>
  <feature name="Avoidance of dirty, dangerous or demeaning work" weight="0.0129" kind="plug">
    <basis>13.5% of pay, the average of 15% and 12% to get out of heavy physical work (Maestas and others 2018)</basis>
    <question>Is the work free of dirty, dangerous or demeaning tasks?</question>
  </feature>
  <feature name="Job security" weight="0.0124" kind="plug">
    <basis>13% of pay, for a permanent contract (Non and others 2019)</basis>
    <question>Does the person expect the job to last?</question>
  </feature>
  <feature name="Respect" weight="0.0124" kind="plug">
    <basis>13% of pay, the average of 19.5% for a job with no bullying or aggression (Collis and Van Effenterre 2025) and 6% for a supervisor's respect, computed from Dube and others 2022</basis>
    <question>Do the people at work treat the person with respect?</question>
  </feature>
  <feature name="Role fit" weight="0.0119" kind="guess">
    <basis>12.5% of pay, because fit had more to do with staying than pay did (Rubenstein and others 2017)</basis>
    <question>Does the role suit the person's skills?</question>
  </feature>
  <feature name="Debt/trust" weight="0.0114" kind="plug">
    <basis>12% of pay, the yearly rate that banks charge on a personal loan (Federal Reserve 2026)</basis>
    <question>Does whoever gave the task still owe the person for it?</question>
  </feature>
  <feature name="Commission/profit sharing" weight="0.0105" kind="plug">
    <basis>11% of pay, the average of 1.5% that employees put into an at-risk bonus (Hallock 2013) and about 20% that workers wanted as variable pay (Kurtulus and others 2011)</basis>
    <instance id="commission"/>
    <instance id="performance bonus"/>
    <instance id="profit sharing"/>
  </feature>
  <feature name="Attention from coworkers" weight="0.0095" kind="plug">
    <basis>10% of pay, given up to keep pace with friends at work (Bandiera and others 2010)</basis>
    <question>Do coworkers give the person attention, such as questions about the person's work?</question>
  </feature>
  <feature name="Steady pay" weight="0.0095" kind="plug">
    <basis>10% of pay, given up for pay that stays the same each month (Ganong and others 2025, revised 2026)</basis>
    <question>Does the person's paycheck stay about the same each week?</question>
  </feature>
  <feature name="Favoritism" weight="0.0086" kind="plug">
    <basis>9% of pay, the gain of workers whose manager favored them (Bandiera and others 2009)</basis>
    <question>Was the person promised to be picked ahead of others later?</question>
  </feature>
  <feature name="Associated prestige" weight="0.0076" kind="plug">
    <basis>8% of pay, the gap for chief executives at admired companies (Focke and others 2017)</basis>
    <instance id="byline"/>
    <instance id="reputation"/>
  </feature>
  <feature name="W-2 payroll taxes covered" weight="0.0073" kind="plug">
    <basis>7.65% of wages, set by law (26 U.S.C. 3111)</basis>
    <question>Does the company cover the employer's payroll taxes for the person as a W-2 employee?</question>
  </feature>
  <feature name="Larger purpose" weight="0.0072" kind="plug">
    <basis>7.5% of pay, the average of 4% (Maestas and others 2018) and 11% (Non and others 2019)</basis>
    <question>Does the work serve a larger purpose, such as safer job sites?</question>
  </feature>
  <feature name="Choosing how to work" weight="0.0067" kind="plug">
    <basis>7% of pay, the average of 4% (Maestas and others 2018) and 10% (Non and others 2019)</basis>
    <question>Does the person choose how to do the work?</question>
  </feature>
  <feature name="Remote work" weight="0.0057" kind="plug">
    <basis>6% of pay, the average of 4% (Maestas and others 2018) and 8% (Mas and Pallais 2017)</basis>
    <question>Can the person work remotely?</question>
  </feature>
  <feature name="SME support" weight="0.0057" kind="plug">
    <basis>6% of pay, for mentoring, converted (Sockin 2022)</basis>
    <question>Do subject-matter experts (SMEs) help the person with the work?</question>
  </feature>
  <feature name="Free schedule" weight="0.0057" kind="plug">
    <basis>6% of pay, the average of 3% (Mas and Pallais 2017) and 9% (Maestas and others 2018)</basis>
    <question>Does the person choose when to work?</question>
  </feature>
  <feature name="Overtime pay" weight="0.0057" kind="plug">
    <basis>6% of pay, the average of 0%, because about half of job seekers took a job with overtime and half did not (Mas and Pallais 2017), and 12% for working the hours that a person wants (Lachowska and others 2023)</basis>
    <question>Is the person allowed to work overtime for pay?</question>
  </feature>
  <feature name="Access" weight="0.0057" kind="guess">
    <basis>6% of pay</basis>
    <instance id="contacts"/>
    <instance id="rooms"/>
    <instance id="information"/>
  </feature>
  <feature name="Relief" weight="0.0057" kind="guess">
    <basis>6% of pay</basis>
    <question>Does the person get less of something unwanted, such as a weekly report?</question>
  </feature>
  <feature name="Continuous novelty" weight="0.0057" kind="guess">
    <basis>6% of pay</basis>
    <question>Does the work keep bringing something new, so that it does not bore the person?</question>
  </feature>
  <feature name="On-call bench" weight="0.0053" kind="plug">
    <basis>5.5% of pay, for a moderate workload with adequate resources (Ejebu and others 2026)</basis>
    <question>When the work surges, do people on call take the extra tasks?</question>
  </feature>
  <feature name="Gratitude" weight="0.0048" kind="plug">
    <basis>5% of pay, for an award with no prize money (Larkin 2011)</basis>
    <question>Is the person thanked, such as by name at a meeting?</question>
  </feature>
  <feature name="Learning" weight="0.0048" kind="plug">
    <basis>5% of pay, for training (Maestas and others 2018)</basis>
    <question>Does the person learn something from the work, such as a new program?</question>
  </feature>
  <feature name="Company social events" weight="0.0048" kind="plug">
    <basis>5% of pay, for fun at work, converted (Sockin 2022)</basis>
    <question>Is the person invited to company social events, such as a holiday dinner?</question>
  </feature>
  <feature name="Career progression" weight="0.0038" kind="plug">
    <basis>4% of pay, for career concerns, converted (Sockin 2022)</basis>
    <instance id="senior rate"/>
    <instance id="complex escalations"/>
    <instance id="quality assurance (QA)"/>
  </feature>
  <feature name="Steady hours" weight="0.0038" kind="guess">
    <basis>4% of pay</basis>
    <question>Does reliable work fill the person's usual hours each week?</question>
  </feature>
  <feature name="SME network" weight="0.0038" kind="guess">
    <basis>4% of pay</basis>
    <question>Does the person reach a network of SMEs?</question>
  </feature>
  <feature name="Customer base" weight="0.0038" kind="guess">
    <basis>4% of pay</basis>
    <question>Does the person reach a customer base?</question>
  </feature>
  <feature name="Weekly availability" weight="0.0019" kind="plug">
    <basis>2% of pay, for the work schedule, converted (Sockin 2022)</basis>
    <question>Was the weekly availability that the work needs stated before the work started?</question>
  </feature>
  <feature name="Benefits extended" weight="0.0019" kind="plug">
    <basis>2% of pay, what dental, vision, life and disability insurance cost, computed from Eswaran 2026 and the Bureau of Labor Statistics 2026</basis>
    <instance id="dental insurance"/>
    <instance id="vision insurance"/>
    <instance id="life insurance"/>
    <instance id="disability insurance"/>
  </feature>
  <feature name="Predictability" weight="0.0019" kind="guess">
    <basis>2% of pay</basis>
    <instance id="weekly deliverables"/>
    <instance id="milestones"/>
  </feature>
  <feature name="Onboarding" weight="0.0019" kind="guess">
    <basis>2% of pay</basis>
    <question>Does onboarding teach the person the role in the first weeks?</question>
  </feature>
  <feature name="Paid work sample" weight="0.0019" kind="guess">
    <basis>2% of pay, because a person who tries the work before being hired knows what the job is: turnover in one city government fell from 40% to under 3% after it began to use work samples (Cascio and Phillips 1979), though an earlier study had mixed results (Farr and others 1973)</basis>
    <question>Before being hired, was the person paid to do a short piece of the job, such as one day of the work?</question>
  </feature>
  <feature name="Rare things" weight="0.0019" kind="guess">
    <basis>2% of pay</basis>
    <question>Is the person paid with a thing that is difficult to acquire, such as an out-of-print book?</question>
  </feature>
  <feature name="Fair trade" weight="0.0019" kind="guess">
    <basis>2% of pay</basis>
    <instance id="help in return"/>
    <instance id="contacts"/>
  </feature>
  <feature name="Task scoping" weight="0.0017" kind="guess">
    <basis>1.8% of pay, a fifth of the 9% for managers, converted (Sockin 2022)</basis>
    <question>Is each task scoped before the person starts it?</question>
  </feature>
  <feature name="Clear priorities" weight="0.0017" kind="guess">
    <basis>1.8% of pay, a fifth of the 9% for managers, converted (Sockin 2022)</basis>
    <question>Does the person know which task comes first?</question>
  </feature>
  <feature name="Structured feedback" weight="0.0017" kind="guess">
    <basis>1.8% of pay, a fifth of the 9% for managers, converted (Sockin 2022)</basis>
    <question>Does the person get structured feedback on the work?</question>
  </feature>
  <feature name="Weekly check-ins" weight="0.0017" kind="guess">
    <basis>1.8% of pay, a fifth of the 9% for managers, converted (Sockin 2022)</basis>
    <question>Does one named person check in with the person each week?</question>
  </feature>
  <feature name="Accountability" weight="0.0017" kind="guess">
    <basis>1.8% of pay, a fifth of the 9% for managers, converted (Sockin 2022)</basis>
    <question>Does a named person follow up on the work?</question>
  </feature>
  <feature name="Work tools" weight="0.0010" kind="guess">
    <basis>1% of pay</basis>
    <question>Does the person get the use of work tools, such as a laptop?</question>
  </feature>
  <feature name="Software licenses" weight="0.0010" kind="guess">
    <basis>1% of pay</basis>
    <question>Does the person get the use of software licenses, such as a drawing program?</question>
  </feature>
  <feature name="Unpaid leave on short notice" weight="0.0010" kind="guess">
    <basis>1% of pay</basis>
    <question>Can the person take unpaid leave on short notice?</question>
  </feature>
  <feature name="Tuition reimbursement" weight="0.0010" kind="guess">
    <basis>1% of pay</basis>
    <question>Does the company pay for the person's school?</question>
  </feature>
</ontology>
```

## Frames

The frames are default frames, in the folder frame-library beside this file, with one frame in each XML file. Each is named for one kind of position and holds the feature values typical of it, taken from the observed frames of people who hold that position. The name triggers the whole frame, so a job called volunteer work has a value for every feature before anything else is known. Start a job from the named frame, then change each value that the record or the person settles. A frame can stand in any of the three blocks in the next section.

| Default frame | XML file | Index score of the job alone |
|---|---|---|
| primary employment | frame-library/primary-employment.xml | 0.88 |
| secondary employment | frame-library/secondary-employment.xml | 0.25 |
| academic appointment | frame-library/academic-appointment.xml | 0.11 |
| volunteer | frame-library/volunteer.xml | 0.10 |

Read only the file that the job needs. An agent that read this skill from GitHub's raw address gets the file the same way, such as https://raw.githubusercontent.com/PA-DATA-GP/core-skills/main/compensation/frame-library/volunteer.xml. The index score is computed, so compute it again when a value or a feature weight changes.

All the feature values are estimates, so improve them as more people are measured. Each file says which observed frames are behind it, and gives the source beside a value that has one. Each file lists every feature, so a feature added to the ontology gets a value in all four files.

## The index score

To get a person's index score, give each feature a value from 0 to 1 for how much of it the person has, multiply each value by the feature weight, and add the products for all the features. For Monetary, the value is the person's pay for a usual week divided by a full-time week at market pay, and at most 1. Market pay is what the same work pays elsewhere.

When the index score is under the cutoff in the next section, name the features that would bring it to the cutoff. Choose them by what the person wants (rule 3), and do not name favoritism (rule 5). When a person will not do dirty, dangerous or demeaning work at any pay, do not offer it.

There is no such thing as unpaid work. The ontology covers all work, with one set of feature weights and one cutoff. A job that pays $0 is scored like any other job, with a value of 0 for Monetary.

Assume that everybody has three jobs, one in each of three blocks:

- **Profession.** The work that the person does for a living, such as teaching school or engineering.
- **Contribution to profession.** Work that adds to the person's profession, such as an academic appointment.
- **Contribution to community.** Work for the public, such as volunteer work for a political club.

A block names the kind of work for that person, not the employer, so the same employer can stand in a different block for each person. For each block, write where the job is, or write "open" when no job is found, and date the values. An open block is where the person may have room for a job.

Always score the sum of the three jobs: for each feature, add the three values and stop at 1. When the record does not show a job in the second or third block, assume one, with a value of 1 for role fit, choosing how to work and a free schedule, because the person picks it and decides how and when to do it. A second assumed job adds nothing to the first, because those three values are already at 1.

The index score does not show which of the three jobs the person keeps, because a full-time job supplies most of it. To see whether a person is likely to leave one of the jobs, compare the values for that job alone with the earlier dated values for it.

Example: a person works full time at market pay, so Monetary has a value of 1. Gratitude and company social events also have a value of 1, and every other feature has a value of 0 from that job. The other two jobs are not known, so assume them. The index score is 0.59 + 0.0048 + 0.0048 from the full-time job and 0.0119 + 0.0067 + 0.0057 from the assumed jobs, or 0.62. It is under the cutoff of 0.69, so expect the person to leave. The person wants a pension and paid time off. With a value of 1 for Benefits, the index score is 0.74, so expect the person to stay.

Four more examples use the same feature weights and the same cutoff. They cover paid employment at Palo Alto Data Group (PADG), an academic appointment at Stanford's Workforce Lab, and volunteer work for Silicon Valley Working Blue, a political club. Each job's feature values are estimates, and each figure is what the job adds to the index score. The figures are rounded, so a row can differ from its score by 0.01.

| Kind of work | Profession | Contribution to profession | Contribution to community | Index score |
|---|---|---|---|---|
| Paid employment | PADG, one day a week at market pay: 0.28 | assumed: 0.01 | assumed: 0 | 0.29, so expect the person to leave |
| Academic appointment | full-time: 0.65 | Workforce Lab, $0: 0.11 | assumed: 0 | 0.76, so expect the person to stay |
| Club volunteer | full-time: 0.65 | assumed: 0.01 | Working Blue, $0: 0.10 | 0.76, so expect the person to stay |
| All three jobs known | full-time: 0.65 | Workforce Lab, $0: 0.11 | Working Blue, $0: 0.04 | 0.81, so expect the person to stay |

One day of five gives Monetary and Benefits a value of 0.2 each. The full-time job has a value of 1 for Monetary, minimum block of work, no unpaid overtime, steady pay, W-2 payroll taxes covered and steady hours, and a value of 0 for every other feature, so it scores less than the primary employment frame. The examples use the academic appointment frame for the Workforce Lab job and the volunteer frame for the Working Blue job. The two frames have values over 0 for many of the same features, so the second job adds only what the first left under 1. With two assumed jobs, the full-time job scores 0.67, under the cutoff.

## Cutoff definition

The cutoff between stay and leave is an index score of 0.69. It is a working number, guessed through a review of past employees. The review uses only past employees who held the job as their primary job, not those who held it as a second job. At 0.69 or more, expect the person to stay. Under 0.69, expect the person to leave.

The cutoff was set when the index score counted one job. It was reviewed for three jobs on 27 December 2026, and it stays at 0.69. With the job that they left as the primary job and the other two assumed, all the past employees in the review score under 0.69. The review does not show that 0.69 is better than a lower cutoff, because it has no comparable group of people who stayed.

Because no one in the review stayed, the review compares the index score with how long each person stayed. Count the months from the person's first day to the day when the job stopped being the person's primary job, and take the rank correlation of the months with the scores. It is 1 when a higher score always goes with a longer stay, and 0 when the two are unrelated. On 27 December 2026 it was 0.4 for the 13 past employees whose dates are in the record. With 13 people, chance alone gives that much about one time in nine, so the index score does not yet show how long a person stays.

A bare full-time job, like the one in the examples, scores 0.67 with two assumed jobs, and 0.76 or more with one known $0 job. For a person with such a job, the cutoff then mostly shows whether a second or third job is known, so look for one in the record before expecting the person to leave. The primary employment frame scores 0.88 by itself, over the cutoff whatever the other two jobs are.

The cutoff is pragmatic. A later review can move it, and a change to the feature weights calls for a new review. The review used the feature weights of version 0.46. Version 0.47 added four features and scaled the feature weights again, and no review has been done since.

## Alternative calculation in dollars

The same feature values also give a sum in dollars an hour. The dollars for Monetary are the person's pay for a usual week, divided by the hours in a full-time week. The dollars for Benefits are the sum of the prices in the table below. Neither one uses a feature value, so add the pay and the benefits of all three jobs. The dollars for every other feature are its percent of pay times market pay times its feature value, with the values of the three jobs added as above. Add the dollars for all the features. When the work is dirty, dangerous or demeaning, take market pay from easier work that needs the same skill, so that the extra pay for it counts as pay above market pay.

| Benefit | Price |
|---|---|
| health insurance | $0.97 for each dollar that the company pays (Johnston 2025) |
| health stipend | $1.00 for each dollar, when the person's pay does not already include it |
| retirement contribution | $1.04 for each dollar that the company pays (Johnston 2025) |
| access to a 401(k) with no match | 4.4% of market pay (Cole and Taska 2023) |
| pension | $0.60 for each dollar that the company pays (Johnston 2025) |
| paid time off | 1.64% of market pay for each paid day off in the year up to ten, then 0.66% for each day up to twenty (Maestas and others 2018) |
| deferred bonus | $1.00 for each dollar that the person expects to get, a guess |

To price a benefit by the hour, divide what the company pays for it in a year by the hours in a full-time year.

The cutoff in dollars is 2.6 times market pay. It is a working number too, guessed through the same review of past employees, and it stays there after the review for three jobs. At or over it, expect the person to stay. Under it, expect the person to leave.

## Rules

1. **Name the compensation before the person is asked.** For each task, say which features the person gets, who gives them and when. Learning, larger purpose and continuous novelty come from the work itself, so for those name the part of the work that brings them. The person can then consider the task before agreeing to it. For money, name the budget that pays. When there is nothing to name, tell whoever gives the task, so that the person is not asked to work for nothing.
   - Not named: "Ask a volunteer to draft the invitation."
   - Named: "Ask a volunteer to draft the invitation. The volunteer gets access: a seat at the dinner with the speaker on May 3, which the chair has agreed to give."
2. **Paid work is paid in money.** When whoever gives the task already pays the person for this kind of work, the feature is monetary, at the pay already agreed. Another feature can be added to the pay. None takes its place. Part of the rate can be traded for benefits, such as a health stipend or paid time off, when the person agrees to the trade.
3. **Choose by what the person wants.** The person who gets the compensation decides what it is worth (Cohen and Bradford 2005, page 76). Look in the record, such as mail and earlier chats, for what the person asked for, or accepted for an earlier task. When the record does not show it, say so. Ask again over the years, because what a person wants changes: experienced teachers would pay more to keep a pension, and new teachers had no strong preference (Fuchsman and others 2020). Do not name gratitude, learning or larger purpose by default. Each repeat makes a thank-you count for less (page 74), and learning or larger purpose can be claimed for any task.
4. **Offer only what has been agreed.** The money, the access or the name belongs to someone, and that person agrees before it is offered. Until then the compensation is a proposal, and the person who would do the task is not told of it.
5. **Do not offer favoritism.** The person who is passed over pays for it and did not agree to it. When a task comes with a promise to pick the person later, say that the promise is favoritism, and propose another feature. Picking a person later because that person's work was good is not favoritism.
6. **Write down each debt.** A fair trade names the return when the task is given. A debt leaves the return open, so it takes trust (Blau 1964). Write who owes whom, for which task and since when, in the place where the task is kept. The debt stays open until it is repaid in another feature. Name an open debt before the person is given another task.
7. **Prevent six reasons that people leave.** When a person does paid tasks over time, check for each one. When most people left in the first 90 days, start with role fit, and leave the pay as it is when it is at market pay. A higher rate fixes none of the six. It can only make up for them, and pay alone reaches the cutoff in dollars only at 2.6 times market pay. In a review of turnover studies, rewards beyond pay, leadership and job security each had more to do with who stays than pay did (Rubenstein and others 2017, Table 2).
   - **The work is a side job.** A high hourly rate with a free schedule can draw people who want a side job, and the work then comes behind any steadier job. Add predictability, weekly availability and role fit.
   - **The expectations are unclear.** A skilled person who has to guess what is wanted moves to clearer work. Add task scoping, clear priorities, structured feedback, weekly check-ins and accountability.
   - **The person carries all the risk.** With only an hourly rate, a slow month or a week off pays nothing. Add steady pay, steady hours and an on-call bench, with paid time off or a health stipend for an employee and predictability for a contractor.
   - **The work is boring.** A person who does the same task again and again may look for something new. Add continuous novelty.
   - **The person works alone.** A person who hears only from whoever gives the tasks has no team to stay with. Add attention from coworkers or company social events.
   - **There is no next step.** With one rate for everyone, a person who has mastered the work has nowhere to go. Add career progression.

## The feature weights

Every feature weight is a starting estimate.

- **Plug.** The percent of pay that people would give up for the feature. When no study covers the feature itself, the plug comes from the closest thing that one does cover, which the basis names.
- **Converted plug.** Sockin 2022 gives how far each part of a job moves a worker's rating of the job. On-the-job training moves the rating 0.16 and is worth 5.1 percent of pay (Maestas and others 2018), and the other parts are converted at that rate. A converted plug is used only where no study gives a percent of pay.
- **Guess.** The percent of pay is made up. When a figure is found, replace the guess with it.

The percents of all the features except Monetary and Benefits sum to 304.15, and their feature weights sum to 0.29, so each percent of pay weighs 0.29 / 304.15 = 0.00095. Rounded to four places, all the feature weights came to 0.9999, so On-call bench is rounded up, and all the feature weights sum to 1.0. When a percent changes or a feature is added, scale those feature weights again, so that all the feature weights still sum to 1.0.

The feature weights of Monetary and Benefits sum to 0.71. The sum is computed from what U.S. workers would give up for each working condition, freedom from heavy physical work included, and how many of them have it (Maestas and others 2018). Ten days of paid time off are 0.12 of it, and direct pay is the other 0.59.

When a person at or over the cutoff leaves, or a person under it stays, change the feature weights, first the ones whose kind is guess.

## The sources named above and in the XML files

- Peter M. Blau, Exchange and Power in Social Life. Wiley, 1964, pages 88 to 97, on the return that is set in advance and the favor that is not. Read in summary on 26 December 2026, in the excerpt at https://www.d.umn.edu/cla/faculty/jhamlin/4111/Exchange/BlauReading.html
- Allan R. Cohen and David L. Bradford, "The Influence Model: Using Reciprocity and Exchange to Get What You Need." Journal of Organizational Excellence, Winter 2005. Its list on page 70 is the closest published one found. It covers what people trade for help from those who do not answer to them. Read in summary on 26 December 2026. https://depts.washington.edu/edgh/namibia-lio/files/influence_article_j_org_excellence.pdf
- Alexandre Mas and Amanda Pallais, "Valuing Alternative Work Arrangements." American Economic Review, volume 107, number 12, 2017, pages 3722 to 3759, on what workers would give up to choose their own hours. At time and a half, 55 percent of job seekers chose a 50-hour week over a 40-hour week. Read in search excerpts on 26 and 27 December 2026. https://doi.org/10.1257/aer.20161500
- Alex L. Rubenstein, Marion B. Eberly, Thomas W. Lee and Terence R. Mitchell, "Surveying the forest: A meta-analysis, moderator investigation, and future-oriented discussion of the antecedents of voluntary employee turnover." Personnel Psychology, 2017. It covers employees, not contractors. Read in summary on 26 December 2026. https://doi.org/10.1111/peps.12226
- Nicole Maestas, Kathleen J. Mullen, David Powell, Till von Wachter and Jeffrey Wenger, "The Value of Working Conditions in the United States and Implications for the Structure of Wages." IZA Discussion Paper 11925, October 2018, Table 2A and Appendix Table 5A. The 0.71, the 0.59 and the 0.12 are computed from the two tables, with paid time off counted as money. Read in summary on 26 December 2026. https://docs.iza.org/dp11925.pdf
- Oriana Bandiera, Iwan Barankay and Imran Rasul, "Social Incentives in the Workplace." Review of Economic Studies, volume 77, number 2, 2010, on workers who gave up pay to keep pace with friends. Read in the abstract on 26 December 2026. https://doi.org/10.1111/j.1467-937X.2009.00574.x
- Ian Larkin, "Paying $30,000 for a Gold Star: An Empirical Investigation into the Value of Peer Recognition to Software Salespeople," on an award that carries recognition and no money. Read in search excerpts on 26 December 2026. https://img.nber.org/conferences/2011/OEs11/Larkin.pdf
- Peter Ganong, Pascal Noel, Christina Patterson, Joseph Vavra and Alexander Weinberg, "Earnings Instability." NBER Working Paper 34227, September 2025, revised July 2026, on hourly workers and steady pay. Read in search excerpts on 26 December 2026. https://www.nber.org/papers/w34227
- Arjan Non, Ingrid Rohde, Andries de Grip and Thomas Dohmen, "Mission of the company, prosocial attitudes and job preferences: a discrete choice experiment." CRC TR 224 Discussion Paper 100, 2019, Table 4, page 30, on people in the Netherlands who chose between jobs that pay 1,800 to 2,200 euros a month. The percents are computed against 2,000 euros. Read in summary on 26 December 2026. https://www.wiwi.uni-bonn.de/bgsepapers/boncrc/CRCTR224_2019_100.pdf
- Jason Sockin, "Show Me the Amenity: Are Higher-Paying Firms Better All Around?" CESifo Working Paper 9842, July 2022, Table 3, page 22, on workers' ratings of their jobs. Read in summary on 26 December 2026. https://www.ifo.de/DocDL/cesifo1_wp9842.pdf
- Oriana Bandiera, Iwan Barankay and Imran Rasul, "Social Connections and Incentives in the Workplace: Evidence from Personnel Data." Econometrica, volume 77, number 4, 2009, pages 1047 to 1094, sections 1 and 2.1, on fruit pickers on piece rates who picked and earned 9 percent more when they were socially connected to a manager on a fixed wage. Read in summary on 26 December 2026, in the working paper of September 2007. https://discovery-pp.ucl.ac.uk/14520/1/14520.pdf
- Florens Focke, Ernst Maug and Alexandra Niessen-Ruenzi, "The impact of firm prestige on executive compensation." Journal of Financial Economics, volume 123, number 2, 2017, pages 313 to 336, on chief executives who are paid less at admired companies. Read in the abstract on 26 December 2026. https://www.ecgi.global/publications/working-papers/the-impact-of-firm-prestige-on-executive-compensation
- Andrew C. Johnston, "Preferences, Selection, and the Structure of Teacher Pay." American Economic Journal: Applied Economics, volume 17, number 3, 2025, pages 310 to 346, on teachers in one Texas school district who chose between jobs. The prices are from NBER Working Paper 33088, pages 3, 12 and 13, read in summary on 27 December 2026. https://www.nber.org/papers/w33088
- Allison Cole and Bledi Taska, "Worker Valuation of Retirement Benefits." Working paper, 26 April 2023, page 32 and Table 13, on 1,600 U.S. workers and job seekers who chose between two job offers. The 4.4 percent is its maximum-likelihood estimate for a plan with no match against no plan, and its Table 12 gives 3.4 percent among the people who took the plan at lower pay. The abstract of the version of August 2026 gives nearly 5 percent for having a 401(k) and does not say whether the plan has a match. Read in summary on 27 December 2026. https://static1.squarespace.com/static/6359b264b3612726d53648bb/t/644951232633787cf3e8f564/1682526499863/ACole_JMP_Current.pdf
- Dillon Fuchsman, Josh B. McGee and Gema Zamarro, "Teachers' Willingness to Pay for Retirement Benefits: A National Stated Preferences Experiment." EdWorkingPaper 20-313, 2020. Read in search excerpts on 26 December 2026. https://www.edworkingpapers.com/sites/default/files/ai20-313.pdf
- Board of Governors of the Federal Reserve System, Consumer Credit, G.19, finance rate on 24-month personal loans at commercial banks, 11.90 percent in August 2026. Read in search excerpts on 26 December 2026. https://alfred.stlouisfed.org/series?seid=TERMCBPER24NS
- Internal Revenue Code, 26 U.S.C. 3111, on the employer's Social Security tax of 6.2 percent and Medicare tax of 1.45 percent. Read in summary on 26 December 2026, in the copy at uscode.house.gov. https://www.law.cornell.edu/uscode/text/26/3111
- Manuela R. Collis and Clémentine Van Effenterre, "Workplace Hostility." IZA Discussion Paper 18302, December 2025, page 18, on 2,048 people from a Canadian university who chose between jobs. Read in summary on 26 December 2026. https://docs.iza.org/dp18302.pdf
- Arindrajit Dube, Suresh Naidu and Adam D. Reich, "Power and Dignity in the Low-Wage Labor Market: Theory and Evidence from Wal-Mart Workers." NBER Working Paper 30441, September 2022. The 6 percent is computed from its Tables A2 and A3, as the step from the lowest to the highest answer on a supervisor's respect. Read in summary on 26 December 2026. https://www.nber.org/papers/w30441
- Swati Dhingra and Stephen Machin, "The Crisis and Job Guarantees in Urban India." CEP Discussion Paper 1719, September 2020, page 13 and Exhibit 5, page 24, on 2,512 low-wage workers in Indian cities who chose between their usual daily pay with no guaranteed days and lower pay with at least 100 days of work a year. Read in summary on 26 December 2026. https://cep.lse.ac.uk/pubs/download/dp1719.pdf
- Ourega-Zoé Ejebu, Shabbar Jaffry, Joanne Turnbull, Clare Huxley and Emma Pollard, "Bring our nurses back: a discrete choice experiment to elicit preferences for returning to NHS nursing." BMJ Open, volume 16, number 12, December 2026, Table 4, on 480 nurses in England who had left. Read in summary on 26 December 2026. https://pmc.ncbi.nlm.nih.gov/articles/PMC13879443/
- Di Tong and Haifeng Wang, "More than money: The symbolic role of stock options in tech worker attraction by technology startups." Journal of Business Venturing, volume 41, number 6, November 2026, article 106640, section 3.3.2, on tech workers in China who chose between job offers. The 33 percent is computed from 3,580 yuan a month for the stock options and an average wage of 10,745 yuan a month. The authors call the 3,580 yuan "very crude." Read in summary on 27 December 2026. https://www.sciencedirect.com/science/article/pii/S0883902626000704
- Kevin F. Hallock, "Employee Choice Over Pay Mix." Workspan, volume 56, number 11, November 2013, pages 12 to 14, on a technical company whose employees chose how much of their pay to take as salary, stock options and an at-risk bonus. Women took 8 percent in stock options and men 17 percent, and the 12.5 percent is the middle of the two. Women put 1 percent and men 2 percent into the at-risk bonus, and the 1.5 percent is the middle of the two. Read in summary on 27 December 2026. https://scholarship.richmond.edu/cgi/viewcontent.cgi?article=1093&context=economics-faculty-publications
- Wayne F. Cascio and Niel F. Phillips, "Performance Testing: A Rose Among Thorns?" Personnel Psychology, volume 32, number 4, 1979, pages 751 to 766, on 21 performance tests given to 263 applicants for city government jobs. The turnover figures cover the 9 to 26 months after the tests began. The excerpts do not say whether the applicants were paid. Read in search excerpts on 27 December 2026. https://eric.ed.gov/?id=EJ215389
- James L. Farr, Brian S. O'Leary and C. J. Bartlett, "Effect of Work Sample Test Upon Self-Selection and Turnover of Job Applicants." Journal of Applied Psychology, volume 58, 1973, pages 283 to 285, on 160 applicants for sewing machine jobs. It found some support for lower turnover among the white applicants and none among the Black applicants. Read in search excerpts on 27 December 2026. https://doi.org/10.1037/h0035657
- Fernando Chacón, Gema Gutiérrez, Verónica Sauto, María Luisa Vecina and Alfonso Pérez, "Volunteer Functions Inventory: A Systematic Review." Psicothema, volume 29, number 3, 2017, pages 306 to 316, Table 3, on 48 studies of about 22,000 volunteers. Values rank first among the reasons to volunteer, and understanding, which is learning, ranks second. Read in summary on 27 December 2026. https://www.psicothema.com/pdf/4398.pdf
- Edwin J. Boezeman and Naomi Ellemers, "Volunteering for Charity: Pride, Respect, and the Commitment of Volunteers." Journal of Applied Psychology, volume 92, number 3, 2007, pages 771 to 785, on fundraising volunteers, among whom respect went with the intent to remain. Read in the abstract on 27 December 2026. https://doi.org/10.1037/0021-9010.92.3.771
- Marlene Walk, Ruodan Zhang and Laura C. Littlepage, "'Don't You Want to Stay?' The Impact of Training and Recognition as Human Resource Practices on Volunteer Turnover." Nonprofit Management and Leadership, 2019, on the volunteers of one scouting council in Indiana, where those who got a discretionary award were 34 percent less likely to leave. Read in summary on 27 December 2026. https://doi.org/10.1002/nml.21344
- Jone L. Pearce, "Job Attitude and Motivation Differences Between Volunteers and Employees From Comparable Organizations." Journal of Applied Psychology, volume 68, number 4, 1983, pages 646 to 652, on volunteers' higher social and service motivation and lower intent to leave. Read in summary on 27 December 2026. https://escholarship.org/uc/item/3kp8859s
- Fidan Ana Kurtulus, Douglas Kruse and Joseph Blasi, "Worker Attitudes Toward Employee Ownership, Profit Sharing and Variable Pay." Advances in the Economic Analysis of Participatory and Labor-Managed Firms, volume 12, 2011, pages 143 to 168, Table 1, page 154, on 46,907 workers at 14 firms that already had such plans. Read in summary on 27 December 2026. https://people.umass.edu/fidan/Worker%20Attitudes%20Towards%20EO_Advances_Published_Kurtulus_Kruse_Blasi_Dec2011.pdf
- Marta Lachowska, Alexandre Mas, Raffaele Saggio and Stephen A. Woodbury, "Work Hours Mismatch." NBER Working Paper 31205, May 2023, on workers in Washington State. The 12 percent covers all hours, not only overtime. Read in the abstract on 27 December 2026. https://www.nber.org/papers/w31205
- Kiruba Shankar Eswaran, "What Benefits Do Big Employers Offer in the US?" Eleos, 14 September 2026, on the benefit filings of U.S. employers for 2024. The median premiums for dental, vision, life, short-term disability and long-term disability insurance come to $1,368 a year, and they count what the employer and the employee pay. Read in summary on 27 December 2026. https://www.eleoslife.com/resources/insights/how-america-bundles-employee-benefits-2024-report
- Bureau of Labor Statistics, Employer Costs for Employee Compensation, December 2025, on private wages and salaries of $32.36 an hour, which is $67,309 for 2,080 hours. Read in search excerpts on 27 December 2026. https://www.bls.gov/news.release/ecec.htm
