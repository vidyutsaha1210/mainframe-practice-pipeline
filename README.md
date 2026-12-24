# Practice pipeline (no mainframe needed)

A small COBOL payroll program that GitHub compiles, tests, packages, deploys and rolls back with the free GnuCOBOL compiler.

## Run it
1. Create a new GitHub repository and copy in everything from this folder, including the .github folder.
2. Commit to main.
3. Create a branch and change the program or data/input.txt, then update tests/expected.txt to the output you expect.
   Open a pull request. practice-ci compiles and tests it.
4. Merge. Then: Actions, practice-deploy, Run workflow. The test-env branch now holds that release.
5. Change something, merge and deploy again. Then run practice-rollback to go back one release.

Try a failure: change a rate in data/input.txt without changing tests/expected.txt. The test fails and shows the difference.

GitHub-hosted runners are free for public repositories; private ones use your plan's minutes.

## What this does not show
GnuCOBOL is not IBM Enterprise COBOL. There is no z/OS, JCL, EBCDIC data, Db2 or CICS here, so a pass proves nothing about
your mainframe. For the real thing use the connect starter kit: IBM DBB builds and Wazi Deploy deploys on your z/OS.

Practice change run on 24 Dec 2026.
