This document gives information on releases and how to create them.

### General Information
Releases in hypre are assigned a number of the form MAJOR.MINOR.PATCH, where an increment in one of the digits denotes the following (in general):

* MAJOR - backward incompatible release (API changes)
* MINOR - new features
* PATCH - bug fixes or other trivial changes

This approach is based loosely on [Semantic Versioning](http://semver.org/), but ultimately the decision about any particular release name is subjective and made on an individual basis by the hypre team. Some additional discussion on versioning can also be found in Issue1347 (TODO: Add this issue to github).

### Creating New Releases
Creating a release roughly involves the following: informing the other developers; bumping the release number in a few places; testing and finalizing the code; and tagging. First, create a GitHub issue titled "New hypre release {number}" to advise @Developers of the target release date and ask that master branch updates be avoided until it is complete. Also add the "releases" label to the issue. The following checklist (shown in raw markdown format) contains a detailed list of the remaining steps involved. Copy-and-paste it into the new GitHub release issue to be updated along the way.

```
- [ ] [MAJOR] Initial documentation review meeting.
- [ ] [MAJOR.MINOR] Update user and reference manuals.
- [ ] [MAJOR] Final documentation review meeting.
- [ ] Update `CHANGELOG` file with information regarding contents of this release.
- [ ] Verify that all agreed-upon changes have been committed.
- [ ] Update `config/configure.in` and `CMakeLists.txt` with release number and date, then run `config/bootstrap` and commit changes to the repository.
- [ ] Check that the regression tests all run cleanly
  - [ ] machine-tux
  - [ ] machine-tux-exlibs
  - [ ] machine-rztopaz
  - [ ] machine-syrah
  - [ ] machine-ray.sh
  - [ ] machine-vs-pro.bat
- [ ] Tag repository with release number: `git tag -a v2.11.0 -m "Release v2.11.0"` and push the tags to the central repository: `git push --tags`
- [ ] On the CASC cluster, copy the GitHub release tar file to `/usr/casc/hypre`.
- [ ] On the RZ, copy the GitHub tar file to `/usr/gapps/hypre` (for backup reasons).
- [ ] Close the new release GitHub issue.
```

### Creating New Test Releases (NOTE: Still working on this)
Test releases can be useful prior to official releases. The mkdist script mentioned above can also be used to create a test release tar file for any SHA-1 hash in the repository graph (even nodes that live on branches). For example, to create a test release file for hash f8e1830 (you can use the short or long form here), do the following:

```
~/hypre-dev/tools/mkdist f8e1830
```

With no argument, the script will use the latest SHA-1 hash on the master branch. Test releases may also be pushed to Github as described below to share it with outside developers.
