_Some of this document is motivated by the [GitFlow](http://nvie.com/posts/a-successful-git-branching-model/) model._

## Adding Non-trivial Features

Non-trivial features will be developed on a separate branch. Once the feature is finished, tested, and approved, it will be merged back into the master branch and the development branch will be deleted. Here is an example workflow for feature "foo":

### Create New Development Branch 

Clone hypre into directory `hypre-foo` and change to that directory.

    git clone <hypre-repo> hypre-foo
    cd hypre-foo

Create new branch `foo` (if not already present) and change to that branch.

    git branch foo
    git checkout foo

If co-developing the feature with others, create a shared remote branch and make
sure that push/pull track the remote branch (the `-u` option).

    git push -u origin foo

### Develop code

    git status       # See the status of code changes in the branch
    git add <files>  # Stage files to be commited to the branch
    git commit       # Commit changes
    ...
    git push         # Push changes to the remote branch to share with co-developers
    ...
    git pull         # Pull co-developer changes from remote branch
    ...

### Test the code.

It may be useful to merge the master branch into the feature branch at this point, especially if lots of changes were also made on master. Use the `--no-ff` option any time a merge of two different branches is done, because it produces better branching visualization and history.

    git checkout master       # Change to the master branch
    git pull                  # Pull in any new changes made to the master branch
    git checkout foo          # Change back to the foo branch
    git merge --no-ff master  # Merge master into the foo branch

### Create a pull request

Create a pull request to finalize changes before merging into the master branch.

Before merging, it may be wise to first update the feature branch (as outlined above) if it is behind the master, then run additional tests (even if the code itself has no conflicts, behavior changes are possible).

Merge the feature into the master branch by clicking on the *Merge pull request* button near the bottom of the pull request.  Keep the default setting ("Create a merge commit"), which will use the `--no-ff` option for the merge.

Delete the feature branch after the merge.  The easiest way to do this is by clicking a button from within the pull request.  Alternatively, the branch can be deleted from the branch listing page.  GitHub will automatically provide a *Restore branch* button in the closed pull request.  It is a good idea to delete your local branch as well.

    git branch -d foo

## Useful Git Commands and Information

See a list of local and remote branches and which is the current branch.

    git branch --all

See the commit log in a graphical format showing the branch history.

    git log --graph --oneline --decorate --all

Other useful ways to visualize branch history, commit diffs, ...

* Gitk - Use locally on the command line (i.e., `gitk` or `gitk --all`). Consider setting up (and saving) a custom view 
  with `View -> New view` that shows "All refs" at a minimum.
* GitHub - This is for code that is already pushed.

## Writing Effective Git Commit Logs

When entering commit log information, type in a short descriptive title line following by a blank line then any additional information that may be useful. Git will use the title line in commands like `git log --graph --oneline` above. More discussion on how to write an effective git log message can be found [here](http://chris.beams.io/posts/git-commit/).
