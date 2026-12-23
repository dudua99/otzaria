claim fix-7976s
worker: 99-U7
started: 2026-12-23T12:27:37Z
instructions: notes/linkrep.md (stages A+B only) + FIX.md
wip: wip/7976s b855ecad6f927116d707e854996b7756db8ce05b (history = Otzaria/Otzaria_Website master 7579b459 + wip commit)
done so far:
- stage A code + tests (link_problem target/not_a_link/wrong_target; link_problem_supported ack; linkProblem stored only when != target; digest field only when != target; email + admin label)
- mongod for int tests: conda-forge mongodb-8.0.23 -> MONGOMS_SYSTEM_BINARY=/tmp/.../bin/mongod REQUIRE_MONGODB_TESTS=1
next: CONTRACT.md + shared fixture for link_problem, verify tests fail on master, then stage B missing_link
