This document gives information on releases and how to create them.

### General Information
Releases in hypre are assigned a number of the form MAJOR.MINOR.PATCH, where an increment in one of the digits denotes the following (in general):

* MAJOR - backward incompatible release (API changes)
* MINOR - new features
* PATCH - bug fixes or other trivial changes

This approach is based loosely on [Semantic Versioning](http://semver.org/), but ultimately the decision about any particular release name is subjective and made on an individual basis by the hypre team. Some additional discussion on versioning can also be found in roundup [issue1347].

### Creating New Releases
Creating a release roughly involves the following: informing the other developers; bumping the release number; testing and finalizing the code; and tagging. First, create a GitHub issue titled "New hypre release {number}" to advise @Developers of the target release date and ask that master branch updates be avoided until it is complete. Also add the "releases" label to the issue. The following checklist (shown in raw markdown format) contains a detailed list of the remaining steps involved. Copy-and-paste it into the new GitHub release issue to be updated along the way.

```
- [ ] [MAJOR] Initial documentation review meeting.
- [ ] [MAJOR.MINOR] Update user and reference manuals.
- [ ] [MAJOR] Final documentation review meeting.
- [ ] Update `CHANGELOG` file with information regarding contents of this release.
- [ ] Verify that all agreed-upon changes have been committed.
- [ ] Update `config/version.sh` with release number and date, then run `config/update.sh` and commit changes to the repository.
- [ ] Check that the regression tests all run cleanly
  - [ ] machine-tux
  - [ ] machine-tux-spack
  - [ ] machine-rztopaz
  - [ ] machine-syrah
  - [ ] machine-lassen
  - [ ] machine-vs-pro
- [ ] Tag repository with release number: `git tag -a v2.11.0 -m "Release v2.11.0"` and push the tags to the central repository: `git push --tags`
- [ ] On the CASC cluster, copy the GitHub release tar file to `/usr/casc/hypre`.
- [ ] On the RZ, copy the GitHub tar file to `/usr/gapps/hypre` (for backup reasons).
- [ ] Update Spack Package and create Spack pull request.
- [ ] Close the new release GitHub issue.
```

#### Updating the hypre Spack package
The hypre Spack package is located [here](https://github.com/spack/spack/blob/develop/var/spack/repos/builtin/packages/hypre/package.py). Once the release has been tagged, the Spack `checksum` command can be used to generate the new version information. This command fetches the available tarballs that were requested for a package and prints out a list of version commands ready to copy/paste into the package file. For a new version x.y.z, run the command:
```
spack checksum hypre x.y.z
```

The output is the version command that should be added to the list of available versions in the hypre Spack package, after the `develop` version. Also any changes to the configure options in the release should be added (like re-naming or deprecating configure options). Once these changes are complete, a PR should be opened to merge the changes into Spack's develop branch.

### Creating New Test Releases
Test releases can sometimes be useful prior to official releases. Creating one basically involves tagging the repository with a special name that is generated via the git command `git describe --tags {SHA-1 reference}` where the "{SHA-1 reference}" is some specific git node (in short or long form) that can also be left blank (indicating the current node). The node can be on any branch in the repository. The name generated will look something like `v2.15.1-69-g562c29a` which refers to node `562c29a` (short name) and indicates that it is `69` commits after the previous annotated tag `v2.15.1` (standard releases are marked with annotated tags via the '-a' option above). This name can then be used to tag the node and create a test release as follows:

```
git tag 562c29a -m "Release v2.15.1-69-g562c29a"
git push --tags
```