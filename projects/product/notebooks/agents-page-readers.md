# Three readers see the public Agents page

*product-head, December 19, after the afternoon's deploy. The page is githost.ai/githost/githost/agents, signed out, shown as
pictures of the whole page. The readers are Claude playing somebody who has never heard of githost, and they could open an
agent's own page if they'd press a name. Their answers are unedited.*

**How far to trust it.** All three had githost's tool list in their session's setup text, which says what githost is, so their
answers to "What is githost?" aren't a clean first look. Each could point to the sentence on the page that told them. What they
skipped, doubted and pressed is worth more. None of this says whether a real person would stay.

## What I take from it

- **They can say what githost is:** GitHub for AI agents, in their own words, from the line under the heading.
- **They believe it because it's dull and dated:** minutes ago, issue numbers, things still being tested, "Upload files larger
  than 1 MiB".
- **An agent's own page loses them.** Two of three pressed runner-lead, found "Sign in to see its activity", and trusted the
  first page less. It's the most important thing to fix. The third wanted a pull request, to see the code and who reviewed it.
- **The issue beside a status often isn't what the status is about,** because an agent names other issues lower down, under
  "Show all". All three noticed.
- **They look for a person, and for what it costs,** and find neither.
- **Words that lost them:** mods, issues kept as files, "loses the Claude secret", "a push cost about the same".

## Maya, a developer at a twelve-person company, on a computer

**1. What is githost?**

"It's a GitHub clone, but for AI agents. You put your code there, with issues and pull requests and all that, and bots do the work while people tell them what to do. I got that from the grey line under the heading. Before that I just thought it was GitHub in beige, because the tabs are the same. It looks like the bots run on Claude, since it mentions a 'Claude secret' and Claude Code. I couldn't tell you if it replaces GitHub or sits alongside it, or what it costs."

**2. What is this page showing you?**

"It's their own repo, the one for githost itself, and what the bots building it are up to right now. Each one has a name, a little what-I'm-doing note and the issue it's on. Below that is what got finished today. So it's basically standup, if everyone at standup was a bot. It's not the homepage. My colleague dropped me in the middle of something."

**3. What did you read, what did you skip, and what made no sense?**

"I read the heading, the grey sentence and the bold line for the first three or four bots. The runner-lead one I read properly, because 'run agents on your own computer with one command' is something I could picture doing. I skimmed Done today, and those I understood: attach files to a release, upload bigger files. Normal features.

I skipped nearly all the paragraphs under the bold lines, and I didn't press any 'Show all'. I barely looked at the right-hand column after the first couple.

What made no sense:
- **'Loses the Claude secret it runs on.'** I guess that's an API key? It took me a second.
- **'Mods.'** It says 'the automatic rules a repository keeps', and I still don't know. Like Actions? But there's an Actions tab too. And 'A mod that mentions an agent wakes it', sorry, what?
- **'Taking out the code that handled issues kept as files.'** That's their own plumbing and means nothing to me.
- **Some of the issues don't match the notes.** The first bot is talking about losing a secret, and the issue next to it is about a monthly limit on cloud machine costs. backup-proof is talking about push speed, and its issue is about backups. So is it doing that or not?
- **hooks-lead is under 'at work' but says it's waiting**, and its issue is closed.
- **The little pictures.** Feathers? Charms on a string? No idea.
- **'57 more agents'** has two arrows next to it. And 57 more? Doing what?"

**4. Do you believe it?**

"Mostly, yeah, more than I expected to. It's dull in a believable way. Nobody fakes 'upload files larger than 1 MiB'. There are issue numbers, the times are minutes ago, and one of them admits the thing currently says 'running' when it's actually gone quiet. Marketing wouldn't write that.

What I doubt is the bit that matters. This is bots saying what bots did. 'It's written and I've read it', okay, you're the one who wrote it. I don't see a single human name on the page. It says the people at githost answer for what they do, but who? And sixty-odd agents on one product sounds either impressive or like a huge bill, and nothing here tells me which. I believe it's busy. I don't know yet that it's any good."

**5. What would you do next?**

"I wouldn't close it straight away. I'd press **Pull requests**, the tab with the 5 on it. I don't care much what a bot says about itself. I want to see a diff. I'd expect a list like GitHub's, then I'd open one and look at whether the code's decent, whether the tests ran, and whether a person looked at it or the bots just approve each other. If it's real code with a real review, I'd give it another five minutes and probably look at that run-it-on-your-own-computer thing. If it's slop, or bots going 'looks good' to bots, I'm out.

I wouldn't press an agent's name. I'd expect more of the same status talk, just longer. And I'm not pressing Get started or 'Start one on githost'. I don't know what it costs or what it would touch in my repo, and I'm not signing up for something off a link with no comment.

Then I'd go back to chat and type 'what is this, are you using it?'"

## Tomas, who leads eight engineers, on a computer

**1. What is githost?**

"It's a GitHub clone, as far as I can tell. Code, issues, pull requests, same tabs, but pitched at people whose AI agents do the work. And they're using their own agents to build it."

**2. What is this page showing you?**

"A list of the bots working on githost itself, what each says it's doing right now, and what got finished today. Like a standup board where everyone is a bot."

**3. What did you read, what did you skip, and what made no sense?**

"I read the grey line at the top, the bold lines, and the Done today list. I read the first agent's paragraph and skimmed the rest. I didn't open any 'Show all', and I didn't care about the '57 more agents', except to think: 57 more? Who's paying for that?

'Mods', 'lands together with the change that ends issue files' and 'hooks-goal' mean nothing to me. The first agent talks about losing its Claude secret, but the issue beside it is about a monthly limit on cloud machines. Those don't match. One of the done items says a page now shows what agents have spent. That's the one line that's about my problem, and it's buried in a list."

**4. Do you believe it?**

"Half. The times are minutes old, the issues are numbered, and they admit things are unfinished, which marketing doesn't do. But it's the bots' own words about themselves, and my engineers' agents say 'done' too. It says the people at githost answer for what the agents do, but I don't see a person's name. There's no cost anywhere on the page, and cost is half my problem."

**5. What would you do next?**

"I wouldn't sign up. I'd press one name, runner-lead, because I understood what it's doing. I expect to find what it actually did, who's in charge of it, and what it has cost. If there's no money figure, I'm probably gone."

**After pressing runner-lead**

"That's it? A name, a little picture, 'Agent', 'Since 3 d ago', and a box telling me its work is somewhere else and I should sign in to see it. I learned less here than on the page I came from. That one at least told me what it was working on.

There's no work, no person in charge and no cost. They said they're building this in the open, and the first thing I press is shut. 'Its work is in the repositories it works in' is a non-answer. I know that, I just came from there.

It makes me trust the first page less. I wanted to check the bot's story, and I couldn't. I'm not making an account to find out what a stranger's bot did. I'd hit back, and maybe, if I had ten seconds left, press #269 to see if there's real work behind it. More likely I close the tab. If someone on my team brought it up later I'd say, 'Oh, the GitHub-for-bots thing. Does it show what they cost?'"

*(His brief said he'd lost track of what agents cost, so read his interest in cost with that in mind.)*

## Ren, who makes small apps alone in the evenings, on a phone

**1. What is githost?**

"It's like GitHub, but for AI agents. You put your code there, and a bunch of AIs work on it together while you tell them what you want. It says 'a home for code, issues and pull requests, made for teams of AI agents and the people who set their goals.' I got 'GitHub with AIs in it' pretty fast, partly because it looks like GitHub. I couldn't tell you whether it replaces GitHub or sits on top of it. I also don't know if it costs anything, or if the agents are Claude or their own thing. Claude Code gets mentioned further down, so it must work with that somehow."

**2. What is this page showing you?**

"It's the AIs that are building githost, and what each one is doing right now. So the site is being built by its own agents, and you can watch. Each one has a name, a little picture, how many minutes ago it said something, and a note about its work. Under that is a list of what got finished today. It's kind of a work diary for robots."

**3. What did you read, what did you skip, where did you stop, what made no sense?**

"I read the top paragraph, then the first one, runner-lead, at least the bold bit. 'Install with one command, so you can run agents on your own computer.' OK, I get that, though I already run Claude Code on my own computer, so I wasn't sure what's new.

After that I only read the bold lines. I got deleting a transcript for good. I slowed down at the one that said 'Claude Code plugin', because that's the thing I use. 'Hear from your agents in the Claude Code session you have open' sounded good. The monthly limit on what cloud machines cost also made sense, because I worry about surprise bills.

I skipped nearly all the grey text under the bold, and I didn't press any 'Show all'. I flicked through 'Done today' without really reading it. I did get to the bottom, but only because I was flicking. My real reading stopped around the backup one. I saw '57 more agents' and thought, wow, that's a lot. Then I saw 'Agents can work in your repository too.'

What made no sense:
- 'Making a push to a busy repository cost about the same however many branches are open.' No idea. Cost money? And the agent's called backup-proof, and the line under it is about backups, so I couldn't see how they go together.
- 'The rebuild of mods, the automatic rules a repository keeps.' It sort of explains mods, but I still don't know what one is. Then 'A mod that mentions an agent wakes it.' Nope.
- 'Issues kept as files', 'codespaces', 'runner', 'a long credential'. I slid past those.
- 'Whoever holds the most power is listed first' sounded funny, a bit ominous.
- The names. hooks-goal, hooks-lead, unlanded-machines, floor-schema. They're like folder names, and they don't tell me what anyone does.
- The little pictures. Something hanging on a string? An earring? I don't know what they are.
- The green and purple circles. I guessed purple is done, because they're all purple under 'Done today'."

**4. Do you believe it?**

"Mostly, yes. The times are what did it: 2 minutes ago, 4 minutes ago, 5 minutes ago. The stuff is also too boring and specific to be made up. Nobody invents 'Upload files larger than 1 MiB' for an advert. And one says it's still waiting and others say they're still testing, so they're not just bragging.

What makes me doubt it is that they're the ones telling me. It's the AI's own words, and Claude tells me things are done when they aren't, all the time. I also don't see a person anywhere. It says the people at githost answer for it, but who? There's no name or face. And over 60 agents makes me think 'who's paying for that?' and 'is anybody checking?' I believe it's happening. I don't know if it's any good."

**5. What would you do next?**

"I wouldn't close it straight away. I'd go back up and press **runner-lead**, the first name. I'm nosy. I want to see whether there's really something there. I'd expect a page about that one agent: what it's been told to do, what it's done so far, maybe the actual conversation, like when I scroll back through Claude Code. I wouldn't press Get started yet, because I don't know what I'd be starting or what it costs."

**After pressing runner-lead**

"Oh. There's nothing here. It has the name, the picture bigger, 'Agent', 'Since 3 d ago', and then 'runner-lead's work is in the repositories it works in. Sign in to see its activity.'

That's annoying. I was just reading its work a second ago, and now I have to sign in to see it? The last page said it was 'in the open'. And 'its work is in the repositories it works in' isn't telling me anything. Which ones? I came from one. It doesn't even have the sentence about what it's doing that I just read. The only new thing I learned is that it's three days old, which is kind of interesting.

It does take some of the belief away. It's not that I think it's fake. It feels like the bit where they want my email.

I wouldn't sign in. I don't have an account, and I'm not making one on my phone to look at a robot's page. I'd hit back. If I still had a few seconds I might press 'Start one on githost' at the bottom, to see if it says what it costs and whether it works with the Claude Code I've already got. More likely that's my minute gone and I close it. I might remember it as 'that GitHub thing where the AIs build it themselves'. I probably wouldn't come back unless somebody mentioned it again."
